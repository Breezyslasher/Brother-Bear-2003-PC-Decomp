class StatusManager extends HudItemManager
    notplaceable;

const nTOTAL_WIZARD_CARDS = 101;

var StatusGroup sgList;
var int nCanvasSizeX;
var int nCanvasSizeY;
var Hero playerHero;

event PreBeginPlay()
{
    super(Actor).PreBeginPlay();
    sgList = none;
    nCanvasSizeX = 0;
    nCanvasSizeY = 0;
    return;
}

function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
{
    local StatusGroup sgLoop;

    nCanvasSizeX = Canvas.SizeX;
    nCanvasSizeY = Canvas.SizeY;
    sgLoop = sgList;
    J0x33:

    // End:0x7B [Loop If]
    if(sgLoop != none)
    {
        sgLoop.RenderHudItemManager(Canvas, bMenuMode, bFullCutMode, bHalfCutMode);
        sgLoop = sgLoop.sgNext;
        // [Loop Continue]
        goto J0x33;
    }
    return;
}

function PickupItem(HProp Prop)
{
    local StatusGroup sgUpdate;
    local StatusItem siUpdate;
    local Actor actorTemp;
    local int nOthersInLevel;

    // End:0x2C
    if((Prop.classStatusGroup == none) || Prop.classStatusItem == none)
    {
        return;
    }
    sgUpdate = GetStatusGroup(Prop.classStatusGroup);
    // End:0x114
    if(sgUpdate != none)
    {
        siUpdate = sgUpdate.GetStatusItem(Prop.classStatusItem);
        // End:0xE9
        if(((siUpdate != none) && siUpdate.bDisplayMaxCount == true) && siUpdate.nCount == 0)
        {
            nOthersInLevel = 0;
            // End:0xD4
            foreach AllActors(Prop.Class, actorTemp)
            {
                nOthersInLevel++;                
            }            
            siUpdate.nMaxCount = nOthersInLevel;
        }
        sgUpdate.IncrementCount(Prop.classStatusItem, Prop.nPickupIncrement);
    }
    return;
}

function DropOffItem(HProp Prop)
{
    local StatusGroup sgUpdate;

    // End:0x2C
    if((Prop.classStatusGroup == none) || Prop.classStatusItem == none)
    {
        return;
    }
    sgUpdate = GetStatusGroup(Prop.classStatusGroup);
    // End:0x7E
    if(sgUpdate != none)
    {
        sgUpdate.IncrementCount(Prop.classStatusItem, -Prop.nPickupIncrement);
    }
    return;
}

function IncrementCount(Class<StatusGroup> classGroup, Class<StatusItem> classItem, int nNum)
{
    local StatusGroup sgUpdate;
    local StatusItem siUpdate;

    sgUpdate = GetStatusGroup(classGroup);
    // End:0x35
    if(sgUpdate != none)
    {
        sgUpdate.IncrementCount(classItem, nNum);
    }
    return;
}

function SetCount(Class<StatusGroup> classGroup, Class<StatusItem> classItem, int nNum)
{
    local StatusItem siUpdate;

    siUpdate = GetStatusItem(classGroup, classItem);
    // End:0x35
    if(siUpdate != none)
    {
        siUpdate.SetCount(nNum);
    }
    return;
}

function IncrementCountPotential(Class<StatusGroup> classGroup, Class<StatusItem> classItem, int nNum)
{
    local StatusGroup sgUpdate;
    local StatusItem siUpdate;

    sgUpdate = GetStatusGroup(classGroup);
    // End:0x35
    if(sgUpdate != none)
    {
        sgUpdate.IncrementCountPotential(classItem, nNum);
    }
    return;
}

function Vector GetHudLocation(HProp Prop)
{
    local StatusGroup sg;

    // End:0x7F
    if((Prop.classStatusGroup == none) || Prop.classStatusItem == none)
    {
        LogInternal("Error: StatusManager data not setup correctly for " $ string(Prop.Class));
        return vect(0.0000000, 0.0000000, 0.0000000);
    }
    sg = GetStatusGroup(Prop.classStatusGroup);
    return sg.GetItemLocation(Prop.classStatusItem, false);
    return;
}

function StatusItem GetStatusItem(Class<StatusGroup> classGroup, Class<StatusItem> classItem)
{
    local StatusGroup sgFound;

    sgFound = GetStatusGroup(classGroup);
    // End:0x34
    if(sgFound != none)
    {
        return sgFound.GetStatusItem(classItem);        
    }
    else
    {
        LogInternal("Error: could not create or find StatusGroup " $ string(classGroup));
    }
    return;
}

function StatusGroup GetStatusGroup(Class<StatusGroup> classGroup)
{
    local StatusGroup sgLoop;

    // End:0x3F
    if(sgList == none)
    {
        sgList = __NFUN_278__(classGroup);
        sgList.sgNext = none;
        sgList.smParent = self;
        return sgList;
    }
    sgLoop = sgList;
    J0x4A:

    // End:0xDD [Loop If]
    if(sgLoop != none)
    {
        // End:0x73
        if(sgLoop.Class == classGroup)
        {
            return sgLoop;
        }
        // End:0xC6
        if(sgLoop.sgNext == none)
        {
            sgLoop.sgNext = __NFUN_278__(classGroup);
            sgLoop.sgNext.smParent = self;
            return sgLoop.sgNext;
        }
        sgLoop = sgLoop.sgNext;
        // [Loop Continue]
        goto J0x4A;
    }
    LogInternal("Error: StatusManager::GetStatusGroup- should not get to here");
    return none;
    return;
}

function CreateStartupItems()
{
    GetStatusItem(Class'HGame.StatusGroupHealth', Class'HGame.StatusItemHealth');
    GetStatusItem(Class'HGame.StatusGroupSalmonPoints', Class'HGame.StatusItemSalmonPoints');
    GetStatusItem(Class'HGame.StatusGroupCrowTotemPower', Class'HGame.StatusItemCrowTotemPower');
    GetStatusItem(Class'HGame.StatusGroupEagleTotemPower', Class'HGame.StatusItemEagleTotemPower');
    GetStatusItem(Class'HGame.StatusGroupWolfTotemPower', Class'HGame.StatusItemWolfTotemPower');
    GetStatusItem(Class'HGame.StatusGroupDenahiHealth', Class'HGame.StatusItemDenahiHealth');
    GetStatusItem(Class'HGame.StatusGroupFishRaceCounter', Class'HGame.StatusItemFishRaceCounter');
    GetStatusItem(Class'HGame.StatusGroupSnowball', Class'HGame.StatusItemSnowball');
    GetStatusItem(Class'HGame.StatusGroupHoneycomb', Class'HGame.StatusItemHoneycomb');
    return;
}

function bool CutQuestion(string question)
{
    return super(Actor).CutQuestion(question);
    return;
}

function AddHealth(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupHealth', Class'HGame.StatusItemHealth', nCount);
    return;
}

function int GetHealthCount()
{
    return GetStatusItem(Class'HGame.StatusGroupHealth', Class'HGame.StatusItemHealth').nCount;
    return;
}

function SetHealthCount(int nCount)
{
    SetCount(Class'HGame.StatusGroupHealth', Class'HGame.StatusItemHealth', nCount);
    return;
}

function AddHealthPotential(int nCount)
{
    IncrementCountPotential(Class'HGame.StatusGroupHealth', Class'HGame.StatusItemHealth', nCount);
    return;
}

function int GetHealthPotentialCount()
{
    return GetStatusItem(Class'HGame.StatusGroupHealth', Class'HGame.StatusItemHealth').nCurrCountPotential;
    return;
}

function AddSalmon(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupSalmon', Class'HGame.StatusItemSalmon', nCount);
    return;
}

function int GetSalmonCount()
{
    return GetStatusItem(Class'HGame.StatusGroupSalmon', Class'HGame.StatusItemSalmon').nCount;
    return;
}

function AddAcorn(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupAcorn', Class'HGame.StatusItemAcorn', nCount);
    return;
}

function AddPinecone(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupPineCone', Class'HGame.StatusItemPineCone', nCount);
    return;
}

function AddSalmonRun(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupSalmonPoints', Class'HGame.StatusItemSalmonPoints', nCount);
    return;
}

function int GetPineConeCount()
{
    return GetStatusItem(Class'HGame.StatusGroupPineCone', Class'HGame.StatusItemPineCone').nCount;
    return;
}

function AddCrowTotemPower(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupCrowTotemPower', Class'HGame.StatusItemCrowTotemPower', nCount);
    return;
}

function AddEagleTotemPower(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupEagleTotemPower', Class'HGame.StatusItemEagleTotemPower', nCount);
    return;
}

function AddWolfTotemPower(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupWolfTotemPower', Class'HGame.StatusItemWolfTotemPower', nCount);
    return;
}

function AddBearTotemPower(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupBearTotemPower', Class'HGame.StatusItemBearTotemPower', nCount);
    return;
}

function AddTigerTotemPower(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupTIgerTotemPower', Class'HGame.StatusItemTigerTotemPower', nCount);
    return;
}

function AddSalmonTotemPower(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupSalmonTotemPower', Class'HGame.StatusItemSalmonTotemPower', nCount);
    return;
}

function AddRamFlower(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupRamFlower', Class'HGame.StatusItemRamFlower', nCount);
    return;
}

function int GetRamFlowerCount()
{
    return GetStatusItem(Class'HGame.StatusGroupRamFlower', Class'HGame.StatusItemRamFlower').nCount;
    return;
}

function AddCharm(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupTananasCharm', Class'HGame.StatusItemTananasCharm', nCount);
    return;
}

function int GetCharmCount()
{
    return GetStatusItem(Class'HGame.StatusGroupTananasCharm', Class'HGame.StatusItemTananasCharm').nCount;
    return;
}

function AddHoneycomb(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupHoneycomb', Class'HGame.StatusItemHoneycomb', nCount);
    return;
}

function int GetHoneycombCount()
{
    return GetStatusItem(Class'HGame.StatusGroupHoneycomb', Class'HGame.StatusItemHoneycomb').nCount;
    return;
}

function AddDenahiHealth(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupDenahiHealth', Class'HGame.StatusItemDenahiHealth', nCount);
    return;
}

function int GetDenahiHealthCount()
{
    return GetStatusItem(Class'HGame.StatusGroupDenahiHealth', Class'HGame.StatusItemDenahiHealth').nCount;
    return;
}

function AddTurbo(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupSpeedBoost', Class'HGame.StatusItemSpeedBoost', nCount);
    return;
}

function ResetTurbo()
{
    SetCount(Class'HGame.StatusGroupSpeedBoost', Class'HGame.StatusItemSpeedBoost', 0);
    return;
}

function AddSnowball(int nCount)
{
    IncrementCount(Class'HGame.StatusGroupSnowball', Class'HGame.StatusItemSnowball', nCount);
    return;
}

function ResetSnowballs()
{
    SetCount(Class'HGame.StatusGroupSnowball', Class'HGame.StatusItemSnowball', 0);
    return;
}

function AddBicorn(int nCount)
{
    return;
}

function AddBoomslang(int nCount)
{
    return;
}

function AddHPointsG(int nCount)
{
    return;
}

function PutGryffInLead()
{
    return;
}

defaultproperties
{
    bHidden=true
}