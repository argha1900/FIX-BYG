// Function
new PlayerText:SERVERHBETD[MAX_PLAYERS][10];

new PlayerText:SpawnStreetHome[MAX_PLAYERS][15];

new PlayerText:LoginStreetHome[MAX_PLAYERS][15];

timer New_SetPlayerRaceCheckpoint[400](playerid, type, Float:x, Float:y, Float:z, Float:nextx, Float:nexty, Float:nextz, Float:size)
{
	DisablePlayerRaceCheckpoint(playerid);
	return SetPlayerRaceCheckpoint(playerid, type, x, y, z, nextx, nexty, nextz, size);
}

SQL_IsLogged(playerid) {
    return (IsPlayerConnected(playerid) && AccountData[playerid][pLogged]);
}

SQL_IsCharacterLogged(playerid)  {
    return (IsPlayerConnected(playerid) && PlayerData[playerid][pLogged]);
}

SetPlayerInteriorEx(playerid, interior)
{
	PlayerData[playerid][pInterior] = interior;
	SetPlayerInterior(playerid, interior);
}

SetPlayerVirtualWorldEx(playerid, world)
{
	PlayerData[playerid][pWorld] = world;
	SetPlayerVirtualWorld(playerid, world);
}

stock SendTextDrawMessageEx(playerid, type = NOTIFICATION_INFO, const text[], {Float, _}:...)
{
    static
        args,
        str[144];

	if(type == NOTIFICATION_ERROR)
	{
		PlayerPlaySound(playerid, 5206 , 0.0, 0.0, 0.0);
	}
	else if(type == NOTIFICATION_SUKSES)
	{
		PlayerPlaySound(playerid, 5203 , 0.0, 0.0, 0.0);
	}
	else
	{
		PlayerPlaySound(playerid, 5205 , 0.0, 0.0, 0.0);
	}

    if((args = numargs()) == 3)
    {
        ShowTDN(playerid, type, text);
    }
    else
    {
        while (--args >= 3)
        {
            #emit LCTRL 5
            #emit LOAD.alt args
            #emit SHL.C.alt 2
            #emit ADD.C 12
            #emit ADD
            #emit LOAD.I
            #emit PUSH.pri
        }
        #emit PUSH.S text
        #emit PUSH.C 144
        #emit PUSH.C str
        #emit PUSH.S 8
        #emit SYSREQ.C format
        #emit LCTRL 5
        #emit SCTRL 4

        ShowTDN(playerid, type, str);
        #emit RETN
    }
    return 1;
}

stock SendJobMessage(jobid, color, const str[], {Float,_}:...)
{
    static
        args,
        start,
        end,
        string[144]
    ;
    #emit LOAD.S.pri 8
    #emit STOR.pri args

    if(args > 12)
    {
        #emit ADDR.pri str
        #emit STOR.pri start

        for (end = start + (args - 12); end > start; end -= 4)
        {
            #emit LREF.pri end
            #emit PUSH.pri
        }
        #emit PUSH.S str
        #emit PUSH.C 144
        #emit PUSH.C string
        #emit PUSH.C args

        #emit SYSREQ.C format
        #emit LCTRL 5
        #emit SCTRL 4

        foreach (new i : Player) if(PlayerData[i][pJob] == jobid) {
            SendClientMessage(i, color, string);
        }
        return 1;
    }
    foreach (new i : Player) if(PlayerData[i][pJob] == jobid) {
        SendClientMessage(i, color, str);
    }
    return 1;
}

stock SendReportMessage(color, const str[], {Float,_}:...)
{
    static
        args,
        start,
        end,
        string[144]
    ;
    #emit LOAD.S.pri 8
    #emit STOR.pri args

    if(args > 8)
    {
        #emit ADDR.pri str
        #emit STOR.pri start

        for (end = start + (args - 8); end > start; end -= 4)
        {
            #emit LREF.pri end
            #emit PUSH.pri
        }
        #emit PUSH.S str
        #emit PUSH.C 144
        #emit PUSH.C string

        #emit LOAD.S.pri 8
        #emit ADD.C 4
        #emit PUSH.pri

        #emit SYSREQ.C format
        #emit LCTRL 5
        #emit SCTRL 4

        foreach (new i : Player)
        {
            if(PlayerData[i][pLogged] && (AccountData[i][pAdmin] >= 1)) {
                SendClientMessage(i, color, string);
            }
        }
        return 1;
    }
    foreach (new i : Player)
    {
        if(PlayerData[i][pLogged] && (AccountData[i][pAdmin] >= 1)) {
            SendClientMessage(i, color, str);
        }
    }
    return 1;
}

stock SendTesterMessage(color, const str[], {Float,_}:...)
{
    static
        args,
        start,
        end,
        string[144]
    ;
    #emit LOAD.S.pri 8
    #emit STOR.pri args

    if(args > 8)
    {
        #emit ADDR.pri str
        #emit STOR.pri start

        for (end = start + (args - 8); end > start; end -= 4)
        {
            #emit LREF.pri end
            #emit PUSH.pri
        }
        #emit PUSH.S str
        #emit PUSH.C 144
        #emit PUSH.C string

        #emit LOAD.S.pri 8
        #emit ADD.C 4
        #emit PUSH.pri

        #emit SYSREQ.C format
        #emit LCTRL 5
        #emit SCTRL 4

        foreach (new i : Player)
        {
            if(PlayerData[i][pLogged] && (AccountData[i][pAdmin] > 0) ) {
                SendClientMessage(i, color, string);
            }
        }
        return 1;
    }
    foreach (new i : Player)
    {
        if(PlayerData[i][pLogged] && (AccountData[i][pAdmin] > 0)) {
            SendClientMessage(i, color, str);
        }
    }
    return 1;
}

stock SendQuestionMessage(color, const str[], {Float,_}:...)
{
    static
        args,
        start,
        end,
        string[144]
    ;
    #emit LOAD.S.pri 8
    #emit STOR.pri args

    if(args > 8)
    {
        #emit ADDR.pri str
        #emit STOR.pri start

        for (end = start + (args - 8); end > start; end -= 4)
        {
            #emit LREF.pri end
            #emit PUSH.pri
        }
        #emit PUSH.S str
        #emit PUSH.C 144
        #emit PUSH.C string

        #emit LOAD.S.pri 8
        #emit ADD.C 4
        #emit PUSH.pri

        #emit SYSREQ.C format
        #emit LCTRL 5
        #emit SCTRL 4

        foreach (new i : Player)
        {
            if(PlayerData[i][pLogged] && (AccountData[i][pAdmin] >= 1)) {
                SendClientMessage(i, color, string);
            }
        }
        return 1;
    }
    foreach (new i : Player)
    {
        if(PlayerData[i][pLogged] && (AccountData[i][pAdmin] >= 1)) {
            SendClientMessage(i, color, str);
        }
    }
    return 1;
}

stock SendDutyMessage(faction, color, const str[], {Float,_}:...)
{
	static
	    args,
	    start,
	    end,
	    string[256]
	;
	#emit LOAD.S.pri 8
	#emit STOR.pri args

	if (args > 8)
	{
		#emit ADDR.pri str
		#emit STOR.pri start

	    for (end = start + (args - 8); end > start; end -= 4)
		{
	        #emit LREF.pri end
	        #emit PUSH.pri
		}
		#emit PUSH.S str
		#emit PUSH.C 144
		#emit PUSH.C string

		#emit LOAD.S.pri 8
		#emit ADD.C 4
		#emit PUSH.pri

		#emit SYSREQ.C format
		#emit LCTRL 5
		#emit SCTRL 4

        foreach (new i : Player)
		{
			if (GetFactionType(i) == faction && PlayerData[i][pOnDuty])
			{
  				SendClientMessage(i, color, string);
			}
		}
		return 1;
	}
	foreach (new i : Player)
	{
		if (GetFactionType(i) == faction && PlayerData[i][pOnDuty]) {
			SendClientMessage(i, color, sprintf("%s", str));
		}
	}
	return 1;
}

stock SendFactionMessageEx(faction, color, const str[], {Float,_}:...)
{
	static
	    args,
	    start,
	    end,
	    string[256]
	;
	#emit LOAD.S.pri 8
	#emit STOR.pri args

	if (args > 8)
	{
		#emit ADDR.pri str
		#emit STOR.pri start

	    for (end = start + (args - 8); end > start; end -= 4)
		{
	        #emit LREF.pri end
	        #emit PUSH.pri
		}
		#emit PUSH.S str
		#emit PUSH.C 144
		#emit PUSH.C string

		#emit LOAD.S.pri 8
		#emit ADD.C 4
		#emit PUSH.pri

		#emit SYSREQ.C format
		#emit LCTRL 5
		#emit SCTRL 4

        foreach (new i : Player)
		{
			if (GetFactionType(i) == faction)
			{
  				SendClientMessage(i, color, string);
			}
		}
		return 1;
	}
	foreach (new i : Player)
	{
		if (GetFactionType(i) == faction) {
			SendClientMessage(i, color, sprintf("%s", str));
		}
	}
	return 1;
}

stock SendFactionMessage(factionid, color, const str[], {Float,_}:...)
{
	static
	    args,
	    start,
	    end,
	    string[250]
	;
	#emit LOAD.S.pri 8
	#emit STOR.pri args

	if (args > 12)
	{
		#emit ADDR.pri str
		#emit STOR.pri start

	    for (end = start + (args - 12); end > start; end -= 4)
		{
	        #emit LREF.pri end
	        #emit PUSH.pri
		}
		#emit PUSH.S str
		#emit PUSH.C 144
		#emit PUSH.C string
		#emit PUSH.C args

		#emit SYSREQ.C format
		#emit LCTRL 5
		#emit SCTRL 4
		
		if(strlen(str) > 70)
		{
			foreach (new i : Player) if (PlayerData[i][pFaction] == factionid) 
			{
				SendClientMessage(i, color, sprintf("%.70s", string));
				SendClientMessage(i, color, sprintf("... %s", string[70]));
			}
		}
		else
		{
			foreach (new i : Player) if (PlayerData[i][pFaction] == factionid) 
			{
				SendClientMessage(i, color, string);
			}
		}

		return 1;
	}
	if(strlen(str) > 70)
	{
		foreach (new i : Player) if (PlayerData[i][pFaction] == factionid) 
		{
			SendClientMessage(i, color, sprintf("%.70s", string));
			SendClientMessage(i, color, sprintf("... %s", string[70]));
		}
	}
	else
	{
		foreach (new i : Player) if (PlayerData[i][pFaction] == factionid) 
		{
			SendClientMessage(i, color, string);
		}
	}
	return 1;
}

stock SendFactionTD(factionid, type, const str[], {Float,_}:...)
{
	static
	    args,
	    start,
	    end,
	    string[144]
	;
	#emit LOAD.S.pri 8
	#emit STOR.pri args


	if (args > 12)
	{
		#emit ADDR.pri str
		#emit STOR.pri start

	    for (end = start + (args - 12); end > start; end -= 4)
		{
	        #emit LREF.pri end
	        #emit PUSH.pri
		}
		#emit PUSH.S str
		#emit PUSH.C 144
		#emit PUSH.C string
		#emit PUSH.C args

		#emit SYSREQ.C format
		#emit LCTRL 5
		#emit SCTRL 4

		foreach (new i : Player) if (PlayerData[i][pFaction] == factionid) 
		{
		    SendTextDrawMessageEx(i, type, sprintf("%s", str));
		}
		return 1;
	}
	foreach (new i : Player) if (PlayerData[i][pFaction] == factionid) 
	{
 		SendTextDrawMessageEx(i, type, sprintf("%s", str));
	}
	return 1;
}


stock UpdatePlayerSkin(playerid, skinid)
{
	SetPlayerSkin(playerid, skinid);
	PlayerData[playerid][pSkin] = skinid;
}

stock RandomEx(min, max)
{
	new rand = random(max-min)+min;
	return rand;
}


GetEngineStatus(vehicleid)
{
	static
	engine,
	lights,
	alarm,
	doors,
	bonnet,
	boot,
	objective;

	GetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);

	if(engine != 1)
		return 0;

	return 1;
}


stock LockVehicle(vehicleid,status)
{
	new engine,lights,alarm,doors,bonnet,boot,objective;
	GetVehicleParamsEx(vehicleid,engine,lights,alarm,doors,bonnet,boot,objective);
	SetVehicleParamsEx(vehicleid,engine,lights,alarm,status,bonnet,boot,objective);
}

stock GetTrunkStatus(vehicleid)
{
	static
	engine,
	lights,
	alarm,
	doors,
	bonnet,
	boot,
	objective;

	GetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);

	if(boot != 1)
		return 0;

	return 1;
}

stock IsPlayerNearBoot(playerid, vehicleid)
{
	static
		Float:fX,
		Float:fY,
		Float:fZ;

	GetVehicleBoot(vehicleid, fX, fY, fZ);

	return (GetPlayerVirtualWorld(playerid) == GetVehicleVirtualWorld(vehicleid)) && IsPlayerInRangeOfPoint(playerid, 3.5, fX, fY, fZ);
}

stock GetLightStatus(vehicleid)
{
	static
	engine,
	lights,
	alarm,
	doors,
	bonnet,
	boot,
	objective;

	GetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);

	if(lights != 1)
		return 0;

	return 1;
}

stock IsEngineVehicle(vehicleid)
{
	static const g_aEngineStatus[] = {
	    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
	    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1,
	    1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1,
	    1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
	    1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
	    1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1,
	    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1,
	    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
	    1, 1, 1, 1, 0, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1,
	    1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 0, 0, 1, 1, 0, 1, 1, 1, 1, 1,
	    1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0
	};
    new modelid = GetVehicleModel(vehicleid);

    if (modelid < 400 || modelid > 611)
        return 0;

    return (g_aEngineStatus[modelid - 400]);
}

stock IsDoorVehicle(vehicleid)
{
	switch (GetVehicleModel(vehicleid))
	{
		case 400..424, 426..429, 431..440, 442..445, 451, 455, 456, 458, 459, 466, 467, 470, 474, 475:
		    return 1;

		case 477..480, 482, 483, 486, 489, 490..492, 494..496, 498..500, 502..508, 514..518, 524..529, 533..536:
		    return 1;

		case 540..547, 549..552, 554..562, 565..568, 573, 575, 576, 578..580, 582, 585, 587..589, 596..605, 609:
			return 1;
	}
	return 0;
}

FormatNumber(number, prefix[] = "$")
{
	static
		value[32],
		length;

	format(value, sizeof(value), "%d", (number < 0) ? (-number) : (number));

	if ((length = strlen(value)) > 3)
	{
		for (new i = length, l = 0; --i >= 0; l ++) {
		    if ((l > 0) && (l % 3 == 0)) strins(value, ",", i + 1);
		}
	}
	if (prefix[0] != 0)
	    strins(value, prefix, 0);

	if (number < 0)
		strins(value, "-", 0);

	return value;
}

stock GetServerTimeString()
{
    new AmPm[3], TimeStr[16], mn, hr, sec;
    gettime(hr, mn, sec);

    if(hr >= 0 && hr < 12) AmPm = "AM";
    else AmPm = "PM";

    if(hr == 0) hr = 12;
    else if(hr > 12) hr -= 12;

    format(TimeStr, sizeof(TimeStr), "%02d:%02d:%02d %s", hr, mn, sec, AmPm);
    return TimeStr;
}

stock GiveMoney(playerid, amount, reason[] = "unknown")
{
   	printf(sprintf("[%s] Uang %s bertambah sebesar $%i. (T: $%i) (R: %s). ", GetServerTimeString(), ReturnName(playerid), amount, GetMoney(playerid), reason));
	Inventory_Add(playerid, "Money", 1212, amount);

	#if defined DISCORD
		//dcc_SendChannelMessage(//dcc_Channel://dcc_FindChannelById("1275438138851983471"), sprintf("```[%s] Uang %s bertambah sebesar $%i. (T: $%i) (R: %s). ```", GetServerTimeString(), ReturnName(playerid), amount, GetMoney(playerid), reason));
	#endif
    return 1;
}

stock TakeMoney(playerid, amount, reason[] = "unknown")
{
	Inventory_Remove(playerid, "Money", amount);
	printf(sprintf("[%s] Uang %s berkurang sebesar $%i. (T: $%i) (R: %s). ~", GetServerTimeString(), ReturnName(playerid), amount, GetMoney(playerid), reason));

	#if defined DISCORD
		//dcc_SendChannelMessage(//dcc_Channel://dcc_FindChannelById("1275438138851983471"), sprintf("```[%s] Uang %s berkurang sebesar $%i. (T: $%i) (R: %s). ~```", GetServerTimeString(), ReturnName(playerid), amount, GetMoney(playerid), reason));
	#endif
	return 1;
}

stock IsPlayerSpawned(playerid)
{
	if (playerid < 0 || playerid >= MAX_PLAYERS)
	    return 0;

	return (GetPlayerState(playerid) != PLAYER_STATE_SPECTATING && GetPlayerState(playerid) != PLAYER_STATE_NONE && GetPlayerState(playerid) != PLAYER_STATE_WASTED);
}

SendPlayerToPlayer(playerid, targetid)
{
	new
	    Float:x,
	    Float:y,
	    Float:z;

	GetPlayerPos(targetid, x, y, z);

	if (IsPlayerInAnyVehicle(playerid))
	{
	    SetVehiclePos(GetPlayerVehicleID(playerid), x, y + 2, z);
		LinkVehicleToInterior(GetPlayerVehicleID(playerid), GetPlayerInterior(targetid));
	}
	else
		SetPlayerPos(playerid, x + 1, y, z);

	SetPlayerInteriorEx(playerid, GetPlayerInterior(targetid));
	SetPlayerVirtualWorldEx(playerid, GetPlayerVirtualWorld(targetid));

	PlayerData[playerid][pHouse] = PlayerData[targetid][pHouse];
	PlayerData[playerid][pBusiness] = PlayerData[targetid][pBusiness];
	PlayerData[playerid][pEntrance] = PlayerData[targetid][pEntrance];
	PlayerData[playerid][pRusun] = PlayerData[targetid][pRusun];
	// PlayerData[playerid][pHospitalInt]  = PlayerData[targetid][pHospitalInt];
}

stock ShowPressButton(playerid, text[], interval = 3000)
{
    if(PlayerData[playerid][pPressBtn]) return 1;

    PlayerPlaySound(playerid, 1057 , 0.0, 0.0, 0.0);
	PlayerTextDrawSetString(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], sprintf("%s", text));

	forex(i, 10)
	{
		TextDrawShowForPlayer(playerid, Pressdv20k[i]);
	}
	PlayerTextDrawShow(playerid, PlayerTextdraws[playerid][textdraw_petunjuk]);

    PlayerData[playerid][pPressBtn] = true;
    PlayerData[playerid][pPressBtnTime] = SetTimerEx("HidePressButton", interval, false, "d", playerid);
    return 1;
}

stock IsValidPressButton(playerid)
{
	if(PlayerData[playerid][pPressBtn]) return 1;
	return 0;
}
Function:HidePressButton(playerid)
{
    PlayerData[playerid][pPressBtn] = false;
	PlayerTextDrawSetString(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], "Devin Mutteki");
	forex(i, 10)
	{
		TextDrawHideForPlayer(playerid, Pressdv20k[i]);
	}
	PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_petunjuk]);
    KillTimer(PlayerData[playerid][pPressBtnTime]);
    return 1;
}

stock GetMonth(bulan)
{
    static
        month[12];

    switch (bulan) {
        case 1: month = "January";
        case 2: month = "February";
        case 3: month = "March";
        case 4: month = "April";
        case 5: month = "May";
        case 6: month = "June";
        case 7: month = "July";
        case 8: month = "August";
        case 9: month = "September";
        case 10: month = "October";
        case 11: month = "November";
        case 12: month = "December";
    }
    return month;
}

ReturnDate()
{
    static date[6], string[72];

    getdate(date[2], date[1], date[0]);
    gettime(date[3], date[4], date[5]);

    format(string, sizeof(string), "%02d %s %d, %02d:%02d:%02d", date[0],GetMonth(date[1]), date[2], date[3], date[4], date[5]);
    return string;
}

RGBAToARGB(rgba)
    return rgba >>> 8 | rgba << 24;
	
stock GetMonthName(Month)
{
	new month[12];

	switch(Month)
	{
        case 1: month = "January";
        case 2: month = "February";
        case 3: month = "March";
        case 4: month = "April";
        case 5: month = "May";
        case 6: month = "June";
        case 7: month = "July";
        case 8: month = "August";
        case 9: month = "September";
        case 10: month = "October";
        case 11: month = "November";
        case 12: month = "December";
	}

	return month;
}

stock GetShortMonthName(Month)
{
	new MonthName[12];

	switch(Month)
	{
		case 1: MonthName = "Jan";
		case 2: MonthName = "Feb";
		case 3: MonthName = "Mar";
		case 4: MonthName = "Apr";
		case 5: MonthName = "May";
		case 6: MonthName = "Jun";
		case 7: MonthName = "Jul";
		case 8: MonthName = "Aug";
		case 9: MonthName = "Sep";
		case 10: MonthName = "Oct";
		case 11: MonthName = "Nov";
		case 12: MonthName = "Dec";
	}
	return MonthName;
}

stock GetDay(Day)
{
	new str[12];
	switch(Day)
	{
		case 1: str = "1";
		case 2: str = "2";
		case 3: str = "3";
		case 4: str = "4";
		case 5: str = "5";
		case 6: str = "6";
		case 7: str = "7";
		case 8: str = "8";
		case 9: str = "9";
		case 10: str = "10";
		case 11: str = "11";
		case 12: str = "12";
		case 13: str = "13";
		case 14: str = "14";
		case 15: str = "15";
		case 16: str = "16";
		case 17: str = "17";
		case 18: str = "18";
		case 19: str = "19";
		case 20: str = "20";
		case 21: str = "21";
		case 22: str = "22";
		case 23: str = "23";
		case 24: str = "24";
		case 25: str = "25";
		case 26: str = "26";
		case 27: str = "27";
		case 28: str = "28";
		case 29: str = "29";
		case 30: str = "30";
		case 31: str = "31";
	}
	return str;
}

stock GetWeekDay(day=0, month=0, year=0)
{
	if(!day)
			getdate(year, month, day);
	new
		szWeekDay[17],
		j,
		e;

	if(month <= 2)
	{
		month += 12;
		--year;
	}

	j = year % 100;
	e = year / 100;

	switch((day + (month+1)*26/10 + j + j/4 + e/4 - 2*e) % 7)
	{
		case 0: szWeekDay = "Saturday";
		case 1: szWeekDay = "Sunday";
		case 2: szWeekDay = "Monday";
		case 3: szWeekDay = "Tuesday";
		case 4: szWeekDay = "Wednesday";
		case 5: szWeekDay = "Tuesday";
		case 6: szWeekDay = "Friday";
	}
	return szWeekDay;
}


ReturnWeaponName(weaponid)
{
	static
		name[32];

	GetWeaponName(weaponid, name, sizeof(name));

	if (!weaponid)
	    name = "None";

	else if (weaponid == 18)
	    name = "Molotov Cocktail";

	else if (weaponid == 44)
	    name = "Nightvision";

	else if (weaponid == 45)
	    name = "Infrared";

	return name;
}

stock SendClientMessageToAllEx(color, const text[], {Float, _}:...)
{
    static
        args,
        str[144];

    /*
         *  Custom Function:that uses #emit to format variables into a string.
         *  This code is very fragile; touching any code here will cause crashing!
    */
    if((args = numargs()) == 2)
    {
        SendClientMessageToAll(color, text);
    }
    else
    {
        while (--args >= 2)
        {
            #emit LCTRL 5
            #emit LOAD.alt args
            #emit SHL.C.alt 2
            #emit ADD.C 12
            #emit ADD
            #emit LOAD.I
            #emit PUSH.pri
        }
        #emit PUSH.S text
        #emit PUSH.C 144
        #emit PUSH.C str
        #emit LOAD.S.pri 8
        #emit ADD.C 4
        #emit PUSH.pri
        #emit SYSREQ.C format
        #emit LCTRL 5
        #emit SCTRL 4

        SendClientMessageToAll(color, str);

        #emit RETN
    }
    return 1;
}


GetVehicleModelByName(const name[])
{
    if(IsNumeric(name) && (strval(name) >= 400 && strval(name) <= 611))
        return strval(name);

    for (new i = 0; i < sizeof(g_arrVehicleNames); i ++)
    {
        if(strfind(g_arrVehicleNames[i], name, true) != -1)
        {
                    return i + 400;
        }
    }
    return 0;
}

IsABoat2(modelid)
{
    switch (modelid) {
        case 430, 446, 452, 453, 454, 472, 473, 484, 493, 595: return 1;
    }
    return 0;
}

IsABoat(vehicleid)
{
    switch (GetVehicleModel(vehicleid)) {
        case 430, 446, 452, 453, 454, 472, 473, 484, 493, 595: return 1;
    }
    return 0;
}

IsABike(vehicleid)
{
    switch (GetVehicleModel(vehicleid)) {
        case 448, 461..463, 468, 521..523, 581, 586, 481, 509, 510: return 1;
    }
    return 0;
}

IsAPlane(vehicleid)
{
    switch (GetVehicleModel(vehicleid)) {
        case 460, 464, 476, 511, 512, 513, 519, 520, 553, 577, 592, 593: return 1;
    }
    return 0;
}

IsATruck(vehicleid) {
    switch (GetVehicleModel(vehicleid)) {
        case 515, 403, 514: return 1;
    }
    return 0;
}

IsAHelicopter(vehicleid)
{
    switch (GetVehicleModel(vehicleid)) {
        case 417, 425, 447, 465, 469, 487, 488, 497, 501, 548, 563: return 1;
    }
    return 0;
}

IsABicycle(vehicleid)
{
    switch (GetVehicleModel(vehicleid)) {
        case 481, 509, 510: return 1;
    }
    return 0;
}


IsSportBike(vehicleid)
{
	new Sport[] = { 581, 461, 521, 463, 522, 523 };
	for(new i = 0; i < sizeof(Sport); i++) {
	    if(GetVehicleModel(vehicleid) == Sport[i]) return 1;
	}
	return 0;
}

IsACruiser(vehicleid)
{
    switch (GetVehicleModel(vehicleid)) {
        case 523, 427, 490, 528, 596..599, 601: return 1;
    }
    return 0;
}

IsAMotor(vehicleid) {
    switch (GetVehicleModel(vehicleid)) {
        case 448, 461..463, 468, 521..523, 581, 586: return 1;
    }
    return 0;
}

IsPlayerInModshop(playerid, Float:range = 3.0)
{
    for(new i = 0; i != sizeof(arrModshop); i++) if(SQL_IsCharacterLogged(playerid) && IsPlayerInRangeOfPoint(playerid, range, arrModshop[i][0], arrModshop[i][1], arrModshop[i][2])) {
        return i;
    }
    return -1;
}

stock SetPlayerCheckpointEx(playerid, Float:x, Float:y, Float:z, Float:size)
{
	defer New_SetPlayerCheckpoint(playerid, x, y, z, size);
}
stock SetPlayerRaceCheckpointEx(playerid, type, Float:x, Float:y, Float:z, Float:nextx, Float:nexty, Float:nextz, Float:size)
{
	defer New_SetPlayerRaceCheckpoint(playerid, type, x, y, z, nextx, nexty, nextz, size);
}

GetPlayerLocation(playerid)
{
    new
        Float:fX,
        Float:fY,
        Float:fZ,
        string[32],
        id = -1;

    if((id = House_Inside(playerid)) != -1)
    {
        fX = HouseData[id][housePos][0];
        fY = HouseData[id][housePos][1];
        fZ = HouseData[id][housePos][2];
    }
    else if((id = Business_Inside(playerid)) != -1)
    {
        fX = BusinessData[id][bizPos][0];
        fY = BusinessData[id][bizPos][1];
        fZ = BusinessData[id][bizPos][2];
    }
    else if((id = Entrance_Inside(playerid)) != -1)
    {
        fX = EntranceData[id][entrancePos][0];
        fY = EntranceData[id][entrancePos][1];
        fZ = EntranceData[id][entrancePos][2];
    }
    else GetPlayerPos(playerid, fX, fY, fZ);

    format(string, 32, GetLocation(fX, fY, fZ));
    return string;
}

Float:GetDistanceBetweenPoints(Float:x1, Float:y1, Float:z1, Float:x2, Float:y2, Float:z2)
{
    x1 -= x2;
    y1 -= y2;
    z1 -= z2;
    return floatsqroot((x1 * x1) + (y1 * y1) + (z1 * z1));
}

stock GetVehicleNameEx(modelid)
{
	new vehname[20];

	if(modelid >= 400 && modelid <= 611) format(vehname, 20,  g_arrVehicleNames[modelid - 400]);

	return vehname;
}

stock GetElapsedTime(time, &hours, &minutes, &seconds)
{
	hours = 0;
	minutes = 0;
	seconds = 0;

	if (time >= 3600)
	{
		hours = (time / 3600);
		time -= (hours * 3600);
	}
	while (time >= 60)
	{
	    minutes++;
	    time -= 60;
	}
	return (seconds = time);
}

stock ReturnTimelapse(start, till)
{
    new ret[32];
	new second = till - start;

	const
		MINUTE = 60,
		HOUR = 60 * MINUTE,
		DAY = 24 * HOUR,
		MONTH = 30 * DAY;

	if (second == 1)
		format(ret, sizeof(ret), "a second");
	if (second < (1 * MINUTE))
		format(ret, sizeof(ret), "%i seconds", second);
	else if (second < (2 * MINUTE))
		format(ret, sizeof(ret), "a minute");
	else if (second < (45 * MINUTE))
		format(ret, sizeof(ret), "%i minutes", (second / MINUTE));
	else if (second < (90 * MINUTE))
		format(ret, sizeof(ret), "an hour");
	else if (second < (24 * HOUR))
		format(ret, sizeof(ret), "%i hours", (second / HOUR));
	else if (second < (48 * HOUR))
		format(ret, sizeof(ret), "a day");
	else if (second < (30 * DAY))
		format(ret, sizeof(ret), "%i days", (second / DAY));
	else if (second < (12 * MONTH))
    {
		new month = floatround(second / DAY / 30);
      	if (month <= 1)
			format(ret, sizeof(ret), "a month");
      	else
			format(ret, sizeof(ret), "%i months", month);
	}
    else
    {
      	new year = floatround(second / DAY / 365);
      	if (year <= 1)
			format(ret, sizeof(ret), "a year");
      	else
			format(ret, sizeof(ret), "%i years", year);
	}
	return ret;
}

stock strmatch(const String1[], const String2[])
{
	if((strcmp(String1, String2, true, strlen(String2)) == 0) && (strlen(String2) == strlen(String1))) return 1;
	else return false;
}

stock GetTimeStringAndSec()
{
    new TimeStr[32];
    new hour, minute, second;
    gettime(hour, minute, second);

    new AmPm[3];
    if(hour >= 0 && hour < 12) AmPm = "AM";
    else AmPm = "PM";

    if(hour == 0) hour = 12;
    else if(hour > 12) hour -= 12;

    format(TimeStr, sizeof(TimeStr), "%02d:%02d:%02d %s", hour, minute, second, AmPm);
    return TimeStr;
}

stock IsACopCar(vehicleid)
{
	new ModelID = GetVehicleModel(vehicleid);
	new vehModelArray[14] = {427, 490, 497, 523, 596, 597, 598, 599, 601};

	for(new v = 0; v < sizeof(vehModelArray); v++)
	{
		if(ModelID == vehModelArray[v]) return 1;
	}

	return false;
}

stock IsBike(vehicleid)
{
	new ModelID = GetVehicleModel(vehicleid);
	new vehModelArray[14] = {581,509,481,462,521,463,510,522,461,448,471,468,586,523};

	for(new v = 0; v < sizeof(vehModelArray); v++)
	{
		if(ModelID == vehModelArray[v]) return 1;
	}

	return false;
}

stock RemoveBuilding(playerid)
{
	// Sprunk machines
 	RemoveBuildingForPlayer(playerid, 1302, 0.0, 0.0, 0.0, 6000.0);
    RemoveBuildingForPlayer(playerid, 1209, 0.0, 0.0, 0.0, 6000.0);
    RemoveBuildingForPlayer(playerid, 955, 0.0, 0.0, 0.0, 6000.0);
    RemoveBuildingForPlayer(playerid, 956, 0.0, 0.0, 0.0, 6000.0);
    RemoveBuildingForPlayer(playerid, 1775, 0.0, 0.0, 0.0, 6000.0);
    RemoveBuildingForPlayer(playerid, 1776, 0.0, 0.0, 0.0, 6000.0);
    RemoveBuildingForPlayer(playerid, 1977, 0.0, 0.0, 0.0, 6000.0);

	// Pump
	RemoveBuildingForPlayer(playerid, 3465, 2120.820, 925.507, 11.257, 0.250);
	RemoveBuildingForPlayer(playerid, 3465, 2114.909, 925.507, 11.257, 0.250);
	RemoveBuildingForPlayer(playerid, 3465, 2109.050, 925.507, 11.257, 0.250);
	RemoveBuildingForPlayer(playerid, 3465, 2109.050, 914.718, 11.257, 0.250);
	RemoveBuildingForPlayer(playerid, 3465, 2114.909, 914.718, 11.257, 0.250);
	RemoveBuildingForPlayer(playerid, 3465, 2120.820, 914.718, 11.257, 0.250);
	RemoveBuildingForPlayer(playerid, 1676, 1941.660, -1778.449, 14.140, 0.250);
	RemoveBuildingForPlayer(playerid, 1676, 1941.660, -1774.310, 14.140, 0.250);
	RemoveBuildingForPlayer(playerid, 1676, 1941.660, -1771.339, 14.140, 0.250);
	RemoveBuildingForPlayer(playerid, 1676, 1941.660, -1767.290, 14.140, 0.250);
	RemoveBuildingForPlayer(playerid, 1686, 655.664, -569.601, 15.359, 0.250);
	RemoveBuildingForPlayer(playerid, 1686, 655.664, -571.210, 15.359, 0.250);
	RemoveBuildingForPlayer(playerid, 1686, 655.664, -560.546, 15.359, 0.250);
	RemoveBuildingForPlayer(playerid, 1686, 655.664, -558.929, 15.359, 0.250);
	RemoveBuildingForPlayer(playerid, 1676, -92.101, -1161.790, 2.960, 0.250);
	RemoveBuildingForPlayer(playerid, 1676, -85.242, -1165.030, 2.632, 0.250);
	RemoveBuildingForPlayer(playerid, 1676, -90.140, -1176.630, 2.632, 0.250);
	RemoveBuildingForPlayer(playerid, 1676, -97.070, -1173.750, 3.031, 0.250);
	RemoveBuildingForPlayer(playerid, 1686, -1610.619, -2721.000, 47.929, 0.250);
	RemoveBuildingForPlayer(playerid, 1686, -1607.300, -2716.600, 47.929, 0.250);
	RemoveBuildingForPlayer(playerid, 1686, -1603.989, -2712.199, 47.929, 0.250);
	RemoveBuildingForPlayer(playerid, 1686, -1600.670, -2707.800, 47.929, 0.250);
	return 1;
}

stock CreateGlobalTextdraw()
{

    InventoryTD[5] = TextDrawCreate(323.000000, 226.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[5], 4);
    TextDrawLetterSize(InventoryTD[5], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[5], 33.500000, 3.500000);
    TextDrawSetOutline(InventoryTD[5], 1);
    TextDrawSetShadow(InventoryTD[5], 0);
    TextDrawAlignment(InventoryTD[5], 1);
    TextDrawColor(InventoryTD[5], -1);
    TextDrawBackgroundColor(InventoryTD[5], 255);
    TextDrawBoxColor(InventoryTD[5], 50);
    TextDrawUseBox(InventoryTD[5], 1);
    TextDrawSetProportional(InventoryTD[5], 1);
    TextDrawSetSelectable(InventoryTD[5], 0);

    InventoryTD[6] = TextDrawCreate(323.000000, 223.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[6], 4);
    TextDrawLetterSize(InventoryTD[6], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[6], 22.000000, 3.500000);
    TextDrawSetOutline(InventoryTD[6], 1);
    TextDrawSetShadow(InventoryTD[6], 0);
    TextDrawAlignment(InventoryTD[6], 1);
    TextDrawColor(InventoryTD[6], -1);
    TextDrawBackgroundColor(InventoryTD[6], 255);
    TextDrawBoxColor(InventoryTD[6], 50);
    TextDrawUseBox(InventoryTD[6], 1);
    TextDrawSetProportional(InventoryTD[6], 1);
    TextDrawSetSelectable(InventoryTD[6], 0);

    InventoryTD[7] = TextDrawCreate(327.000000, 221.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[7], 4);
    TextDrawLetterSize(InventoryTD[7], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[7], 22.000000, 2.500000);
    TextDrawSetOutline(InventoryTD[7], 1);
    TextDrawSetShadow(InventoryTD[7], 0);
    TextDrawAlignment(InventoryTD[7], 1);
    TextDrawColor(InventoryTD[7], -1);
    TextDrawBackgroundColor(InventoryTD[7], 255);
    TextDrawBoxColor(InventoryTD[7], 50);
    TextDrawUseBox(InventoryTD[7], 1);
    TextDrawSetProportional(InventoryTD[7], 1);
    TextDrawSetSelectable(InventoryTD[7], 0);

    InventoryTD[8] = TextDrawCreate(352.000000, 217.000000, "/");
    TextDrawFont(InventoryTD[8], 1);
    TextDrawLetterSize(InventoryTD[8], 0.766665, 1.299999);
    TextDrawTextSize(InventoryTD[8], 400.000000, 17.000000);
    TextDrawSetOutline(InventoryTD[8], 0);
    TextDrawSetShadow(InventoryTD[8], 0);
    TextDrawAlignment(InventoryTD[8], 1);
    TextDrawColor(InventoryTD[8], -1);
    TextDrawBackgroundColor(InventoryTD[8], 255);
    TextDrawBoxColor(InventoryTD[8], 50);
    TextDrawUseBox(InventoryTD[8], 0);
    TextDrawSetProportional(InventoryTD[8], 1);
    TextDrawSetSelectable(InventoryTD[8], 0);

    InventoryTD[9] = TextDrawCreate(151.000000, 123.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[9], 4);
    TextDrawLetterSize(InventoryTD[9], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[9], 144.500000, 6.500000);
    TextDrawSetOutline(InventoryTD[9], 1);
    TextDrawSetShadow(InventoryTD[9], 0);
    TextDrawAlignment(InventoryTD[9], 1);
    TextDrawColor(InventoryTD[9], 185);
    TextDrawBackgroundColor(InventoryTD[9], 255);
    TextDrawBoxColor(InventoryTD[9], 50);
    TextDrawUseBox(InventoryTD[9], 1);
    TextDrawSetProportional(InventoryTD[9], 1);
    TextDrawSetSelectable(InventoryTD[9], 0);

    InventoryTD[10] = TextDrawCreate(132.000000, 120.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[10], 4);
    TextDrawLetterSize(InventoryTD[10], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[10], 15.500000, 10.000000);
    TextDrawSetOutline(InventoryTD[10], 1);
    TextDrawSetShadow(InventoryTD[10], 0);
    TextDrawAlignment(InventoryTD[10], 1);
    TextDrawColor(InventoryTD[10], -1);
    TextDrawBackgroundColor(InventoryTD[10], 255);
    TextDrawBoxColor(InventoryTD[10], 50);
    TextDrawUseBox(InventoryTD[10], 1);
    TextDrawSetProportional(InventoryTD[10], 1);
    TextDrawSetSelectable(InventoryTD[10], 0);

    InventoryTD[11] = TextDrawCreate(126.000000, 130.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[11], 4);
    TextDrawLetterSize(InventoryTD[11], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[11], 2.000000, 207.500000);
    TextDrawSetOutline(InventoryTD[11], 1);
    TextDrawSetShadow(InventoryTD[11], 0);
    TextDrawAlignment(InventoryTD[11], 1);
    TextDrawColor(InventoryTD[11], 142);
    TextDrawBackgroundColor(InventoryTD[11], 255);
    TextDrawBoxColor(InventoryTD[11], 50);
    TextDrawUseBox(InventoryTD[11], 1);
    TextDrawSetProportional(InventoryTD[11], 1);
    TextDrawSetSelectable(InventoryTD[11], 0);

    InventoryTD[12] = TextDrawCreate(135.000000, 112.000000, "0");
    TextDrawFont(InventoryTD[12], 1);
    TextDrawLetterSize(InventoryTD[12], 0.458332, 1.450000);
    TextDrawTextSize(InventoryTD[12], 400.000000, 17.000000);
    TextDrawSetOutline(InventoryTD[12], 0);
    TextDrawSetShadow(InventoryTD[12], 0);
    TextDrawAlignment(InventoryTD[12], 1);
    TextDrawColor(InventoryTD[12], -1);
    TextDrawBackgroundColor(InventoryTD[12], 255);
    TextDrawBoxColor(InventoryTD[12], 50);
    TextDrawUseBox(InventoryTD[12], 0);
    TextDrawSetProportional(InventoryTD[12], 1);
    TextDrawSetSelectable(InventoryTD[12], 0);

    InventoryTD[13] = TextDrawCreate(330.000000, 251.000000, "Berikan");
    TextDrawFont(InventoryTD[13], 1);
    TextDrawLetterSize(InventoryTD[13], 0.170833, 1.149999);
    TextDrawTextSize(InventoryTD[13], 400.000000, 17.000000);
    TextDrawSetOutline(InventoryTD[13], 0);
    TextDrawSetShadow(InventoryTD[13], 0);
    TextDrawAlignment(InventoryTD[13], 1);
    TextDrawColor(InventoryTD[13], -1);
    TextDrawBackgroundColor(InventoryTD[13], 255);
    TextDrawBoxColor(InventoryTD[13], 50);
    TextDrawUseBox(InventoryTD[13], 0);
    TextDrawSetProportional(InventoryTD[13], 1);
    TextDrawSetSelectable(InventoryTD[13], 0);

    InventoryTD[14] = TextDrawCreate(330.000000, 271.000000, "Buang");
    TextDrawFont(InventoryTD[14], 1);
    TextDrawLetterSize(InventoryTD[14], 0.200000, 1.049999);
    TextDrawTextSize(InventoryTD[14], 400.000000, 17.000000);
    TextDrawSetOutline(InventoryTD[14], 0);
    TextDrawSetShadow(InventoryTD[14], 0);
    TextDrawAlignment(InventoryTD[14], 1);
    TextDrawColor(InventoryTD[14], -1);
    TextDrawBackgroundColor(InventoryTD[14], 255);
    TextDrawBoxColor(InventoryTD[14], 50);
    TextDrawUseBox(InventoryTD[14], 0);
    TextDrawSetProportional(InventoryTD[14], 1);
    TextDrawSetSelectable(InventoryTD[14], 0);

    InventoryTD[15] = TextDrawCreate(331.000000, 292.000000, "Tutup");
    TextDrawFont(InventoryTD[15], 1);
    TextDrawLetterSize(InventoryTD[15], 0.200000, 1.049999);
    TextDrawTextSize(InventoryTD[15], 400.000000, 17.000000);
    TextDrawSetOutline(InventoryTD[15], 0);
    TextDrawSetShadow(InventoryTD[15], 0);
    TextDrawAlignment(InventoryTD[15], 1);
    TextDrawColor(InventoryTD[15], -1);
    TextDrawBackgroundColor(InventoryTD[15], 255);
    TextDrawBoxColor(InventoryTD[15], 50);
    TextDrawUseBox(InventoryTD[15], 0);
    TextDrawSetProportional(InventoryTD[15], 1);
    TextDrawSetSelectable(InventoryTD[15], 0);

    InventoryTD[16] = TextDrawCreate(327.000000, 212.000000, "Gunakan");
    TextDrawFont(InventoryTD[16], 1);
    TextDrawLetterSize(InventoryTD[16], 0.166666, 0.849999);
    TextDrawTextSize(InventoryTD[16], 400.000000, 17.000000);
    TextDrawSetOutline(InventoryTD[16], 0);
    TextDrawSetShadow(InventoryTD[16], 0);
    TextDrawAlignment(InventoryTD[16], 1);
    TextDrawColor(InventoryTD[16], -1);
    TextDrawBackgroundColor(InventoryTD[16], 255);
    TextDrawBoxColor(InventoryTD[16], 50);
    TextDrawUseBox(InventoryTD[16], 0);
    TextDrawSetProportional(InventoryTD[16], 1);
    TextDrawSetSelectable(InventoryTD[16], 0);

    InventoryTD[17] = TextDrawCreate(316.000000, 204.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[17], 4);
    TextDrawLetterSize(InventoryTD[17], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[17], 47.000000, 34.000000);
    TextDrawSetOutline(InventoryTD[17], 1);
    TextDrawSetShadow(InventoryTD[17], 0);
    TextDrawAlignment(InventoryTD[17], 1);
    TextDrawColor(InventoryTD[17], 0);
    TextDrawBackgroundColor(InventoryTD[17], 255);
    TextDrawBoxColor(InventoryTD[17], 0);
    TextDrawUseBox(InventoryTD[17], 1);
    TextDrawSetProportional(InventoryTD[17], 1);
    TextDrawSetSelectable(InventoryTD[17], 1);

    InventoryTD[18] = TextDrawCreate(130.000000, 175.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[18], 4);
    TextDrawLetterSize(InventoryTD[18], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[18], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[18], 1);
    TextDrawSetShadow(InventoryTD[18], 0);
    TextDrawAlignment(InventoryTD[18], 1);
    TextDrawColor(InventoryTD[18], 656886271);
    TextDrawBackgroundColor(InventoryTD[18], 255);
    TextDrawBoxColor(InventoryTD[18], 50);
    TextDrawUseBox(InventoryTD[18], 1);
    TextDrawSetProportional(InventoryTD[18], 1);
    TextDrawSetSelectable(InventoryTD[18], 0);

    InventoryTD[19] = TextDrawCreate(130.000000, 227.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[19], 4);
    TextDrawLetterSize(InventoryTD[19], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[19], 40.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[19], 1);
    TextDrawSetShadow(InventoryTD[19], 0);
    TextDrawAlignment(InventoryTD[19], 1);
    TextDrawColor(InventoryTD[19], 656886271);
    TextDrawBackgroundColor(InventoryTD[19], 255);
    TextDrawBoxColor(InventoryTD[19], 50);
    TextDrawUseBox(InventoryTD[19], 1);
    TextDrawSetProportional(InventoryTD[19], 1);
    TextDrawSetSelectable(InventoryTD[19], 0);

    InventoryTD[20] = TextDrawCreate(130.000000, 280.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[20], 4);
    TextDrawLetterSize(InventoryTD[20], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[20], 40.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[20], 1);
    TextDrawSetShadow(InventoryTD[20], 0);
    TextDrawAlignment(InventoryTD[20], 1);
    TextDrawColor(InventoryTD[20], 656886271);
    TextDrawBackgroundColor(InventoryTD[20], 255);
    TextDrawBoxColor(InventoryTD[20], 50);
    TextDrawUseBox(InventoryTD[20], 1);
    TextDrawSetProportional(InventoryTD[20], 1);
    TextDrawSetSelectable(InventoryTD[20], 0);

    InventoryTD[21] = TextDrawCreate(130.000000, 332.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[21], 4);
    TextDrawLetterSize(InventoryTD[21], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[21], 40.000000, 7.000000);
    TextDrawSetOutline(InventoryTD[21], 1);
    TextDrawSetShadow(InventoryTD[21], 0);
    TextDrawAlignment(InventoryTD[21], 1);
    TextDrawColor(InventoryTD[21], 656886271);
    TextDrawBackgroundColor(InventoryTD[21], 255);
    TextDrawBoxColor(InventoryTD[21], 50);
    TextDrawUseBox(InventoryTD[21], 1);
    TextDrawSetProportional(InventoryTD[21], 1);
    TextDrawSetSelectable(InventoryTD[21], 0);

    InventoryTD[22] = TextDrawCreate(172.000000, 175.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[22], 4);
    TextDrawLetterSize(InventoryTD[22], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[22], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[22], 1);
    TextDrawSetShadow(InventoryTD[22], 0);
    TextDrawAlignment(InventoryTD[22], 1);
    TextDrawColor(InventoryTD[22], 656886271);
    TextDrawBackgroundColor(InventoryTD[22], 255);
    TextDrawBoxColor(InventoryTD[22], 50);
    TextDrawUseBox(InventoryTD[22], 1);
    TextDrawSetProportional(InventoryTD[22], 1);
    TextDrawSetSelectable(InventoryTD[22], 0);

    InventoryTD[23] = TextDrawCreate(172.000000, 227.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[23], 4);
    TextDrawLetterSize(InventoryTD[23], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[23], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[23], 1);
    TextDrawSetShadow(InventoryTD[23], 0);
    TextDrawAlignment(InventoryTD[23], 1);
    TextDrawColor(InventoryTD[23], 656886271);
    TextDrawBackgroundColor(InventoryTD[23], 255);
    TextDrawBoxColor(InventoryTD[23], 50);
    TextDrawUseBox(InventoryTD[23], 1);
    TextDrawSetProportional(InventoryTD[23], 1);
    TextDrawSetSelectable(InventoryTD[23], 0);

    InventoryTD[24] = TextDrawCreate(172.000000, 280.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[24], 4);
    TextDrawLetterSize(InventoryTD[24], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[24], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[24], 1);
    TextDrawSetShadow(InventoryTD[24], 0);
    TextDrawAlignment(InventoryTD[24], 1);
    TextDrawColor(InventoryTD[24], 656886271);
    TextDrawBackgroundColor(InventoryTD[24], 255);
    TextDrawBoxColor(InventoryTD[24], 50);
    TextDrawUseBox(InventoryTD[24], 1);
    TextDrawSetProportional(InventoryTD[24], 1);
    TextDrawSetSelectable(InventoryTD[24], 0);

    InventoryTD[25] = TextDrawCreate(172.000000, 332.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[25], 4);
    TextDrawLetterSize(InventoryTD[25], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[25], 40.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[25], 1);
    TextDrawSetShadow(InventoryTD[25], 0);
    TextDrawAlignment(InventoryTD[25], 1);
    TextDrawColor(InventoryTD[25], 656886271);
    TextDrawBackgroundColor(InventoryTD[25], 255);
    TextDrawBoxColor(InventoryTD[25], 50);
    TextDrawUseBox(InventoryTD[25], 1);
    TextDrawSetProportional(InventoryTD[25], 1);
    TextDrawSetSelectable(InventoryTD[25], 0);

    InventoryTD[26] = TextDrawCreate(214.000000, 175.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[26], 4);
    TextDrawLetterSize(InventoryTD[26], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[26], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[26], 1);
    TextDrawSetShadow(InventoryTD[26], 0);
    TextDrawAlignment(InventoryTD[26], 1);
    TextDrawColor(InventoryTD[26], 656886271);
    TextDrawBackgroundColor(InventoryTD[26], 255);
    TextDrawBoxColor(InventoryTD[26], 50);
    TextDrawUseBox(InventoryTD[26], 1);
    TextDrawSetProportional(InventoryTD[26], 1);
    TextDrawSetSelectable(InventoryTD[26], 0);

    InventoryTD[27] = TextDrawCreate(214.000000, 228.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[27], 4);
    TextDrawLetterSize(InventoryTD[27], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[27], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[27], 1);
    TextDrawSetShadow(InventoryTD[27], 0);
    TextDrawAlignment(InventoryTD[27], 1);
    TextDrawColor(InventoryTD[27], 656886271);
    TextDrawBackgroundColor(InventoryTD[27], 255);
    TextDrawBoxColor(InventoryTD[27], 50);
    TextDrawUseBox(InventoryTD[27], 1);
    TextDrawSetProportional(InventoryTD[27], 1);
    TextDrawSetSelectable(InventoryTD[27], 0);

    InventoryTD[28] = TextDrawCreate(215.000000, 280.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[28], 4);
    TextDrawLetterSize(InventoryTD[28], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[28], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[28], 1);
    TextDrawSetShadow(InventoryTD[28], 0);
    TextDrawAlignment(InventoryTD[28], 1);
    TextDrawColor(InventoryTD[28], 656886271);
    TextDrawBackgroundColor(InventoryTD[28], 255);
    TextDrawBoxColor(InventoryTD[28], 50);
    TextDrawUseBox(InventoryTD[28], 1);
    TextDrawSetProportional(InventoryTD[28], 1);
    TextDrawSetSelectable(InventoryTD[28], 0);

    InventoryTD[29] = TextDrawCreate(215.000000, 332.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[29], 4);
    TextDrawLetterSize(InventoryTD[29], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[29], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[29], 1);
    TextDrawSetShadow(InventoryTD[29], 0);
    TextDrawAlignment(InventoryTD[29], 1);
    TextDrawColor(InventoryTD[29], 656886271);
    TextDrawBackgroundColor(InventoryTD[29], 255);
    TextDrawBoxColor(InventoryTD[29], 50);
    TextDrawUseBox(InventoryTD[29], 1);
    TextDrawSetProportional(InventoryTD[29], 1);
    TextDrawSetSelectable(InventoryTD[29], 0);

    InventoryTD[30] = TextDrawCreate(256.000000, 175.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[30], 4);
    TextDrawLetterSize(InventoryTD[30], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[30], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[30], 1);
    TextDrawSetShadow(InventoryTD[30], 0);
    TextDrawAlignment(InventoryTD[30], 1);
    TextDrawColor(InventoryTD[30], 656886271);
    TextDrawBackgroundColor(InventoryTD[30], 255);
    TextDrawBoxColor(InventoryTD[30], 50);
    TextDrawUseBox(InventoryTD[30], 1);
    TextDrawSetProportional(InventoryTD[30], 1);
    TextDrawSetSelectable(InventoryTD[30], 0);

    InventoryTD[31] = TextDrawCreate(256.000000, 228.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[31], 4);
    TextDrawLetterSize(InventoryTD[31], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[31], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[31], 1);
    TextDrawSetShadow(InventoryTD[31], 0);
    TextDrawAlignment(InventoryTD[31], 1);
    TextDrawColor(InventoryTD[31], 656886271);
    TextDrawBackgroundColor(InventoryTD[31], 255);
    TextDrawBoxColor(InventoryTD[31], 50);
    TextDrawUseBox(InventoryTD[31], 1);
    TextDrawSetProportional(InventoryTD[31], 1);
    TextDrawSetSelectable(InventoryTD[31], 0);

    InventoryTD[32] = TextDrawCreate(257.000000, 280.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[32], 4);
    TextDrawLetterSize(InventoryTD[32], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[32], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[32], 1);
    TextDrawSetShadow(InventoryTD[32], 0);
    TextDrawAlignment(InventoryTD[32], 1);
    TextDrawColor(InventoryTD[32], 656886271);
    TextDrawBackgroundColor(InventoryTD[32], 255);
    TextDrawBoxColor(InventoryTD[32], 50);
    TextDrawUseBox(InventoryTD[32], 1);
    TextDrawSetProportional(InventoryTD[32], 1);
    TextDrawSetSelectable(InventoryTD[32], 0);

    InventoryTD[33] = TextDrawCreate(257.000000, 332.000000, "ld_bum:blkdot");
    TextDrawFont(InventoryTD[33], 4);
    TextDrawLetterSize(InventoryTD[33], 0.600000, 2.000000);
    TextDrawTextSize(InventoryTD[33], 39.500000, 7.000000);
    TextDrawSetOutline(InventoryTD[33], 1);
    TextDrawSetShadow(InventoryTD[33], 0);
    TextDrawAlignment(InventoryTD[33], 1);
    TextDrawColor(InventoryTD[33], 656886271);
    TextDrawBackgroundColor(InventoryTD[33], 255);
    TextDrawBoxColor(InventoryTD[33], 50);
    TextDrawUseBox(InventoryTD[33], 1);
    TextDrawSetProportional(InventoryTD[33], 1);
    TextDrawSetSelectable(InventoryTD[33], 0);

    //td kanan
    INVENTORYTDKANAN[0] = TextDrawCreate(382.000000, 130.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[0], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[0], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[0], 2.000000, 105.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[0], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[0], 0);
	TextDrawAlignment(INVENTORYTDKANAN[0], 1);
	TextDrawColor(INVENTORYTDKANAN[0], 142);
	TextDrawBackgroundColor(INVENTORYTDKANAN[0], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[0], 50);
	TextDrawUseBox(INVENTORYTDKANAN[0], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[0], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[0], 0);

	INVENTORYTDKANAN[1] = TextDrawCreate(388.000000, 123.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[1], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[1], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[1], 165.000000, 6.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[1], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[1], 0);
	TextDrawAlignment(INVENTORYTDKANAN[1], 1);
	TextDrawColor(INVENTORYTDKANAN[1], 656886271);
	TextDrawBackgroundColor(INVENTORYTDKANAN[1], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[1], 50);
	TextDrawUseBox(INVENTORYTDKANAN[1], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[1], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[1], 0);

	INVENTORYTDKANAN[1] = TextDrawCreate(386.000000, 176.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[1], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[1], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[1], 39.500000, 6.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[1], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[1], 0);
	TextDrawAlignment(INVENTORYTDKANAN[1], 1);
	TextDrawColor(INVENTORYTDKANAN[1], 656886271);
	TextDrawBackgroundColor(INVENTORYTDKANAN[1], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[1], 50);
	TextDrawUseBox(INVENTORYTDKANAN[1], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[1], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[1], 0);

	INVENTORYTDKANAN[2] = TextDrawCreate(428.000000, 176.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[2], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[2], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[2], 39.500000, 6.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[2], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[2], 0);
	TextDrawAlignment(INVENTORYTDKANAN[2], 1);
	TextDrawColor(INVENTORYTDKANAN[2], 656886271);
	TextDrawBackgroundColor(INVENTORYTDKANAN[2], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[2], 50);
	TextDrawUseBox(INVENTORYTDKANAN[2], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[2], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[2], 0);

	INVENTORYTDKANAN[3] = TextDrawCreate(470.000000, 176.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[3], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[3], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[3], 39.500000, 6.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[3], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[3], 0);
	TextDrawAlignment(INVENTORYTDKANAN[3], 1);
	TextDrawColor(INVENTORYTDKANAN[3], 656886271);
	TextDrawBackgroundColor(INVENTORYTDKANAN[3], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[3], 50);
	TextDrawUseBox(INVENTORYTDKANAN[3], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[3], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[3], 0);

	INVENTORYTDKANAN[4] = TextDrawCreate(513.000000, 176.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[4], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[4], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[4], 39.500000, 6.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[4], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[4], 0);
	TextDrawAlignment(INVENTORYTDKANAN[4], 1);
	TextDrawColor(INVENTORYTDKANAN[4], 656886271);
	TextDrawBackgroundColor(INVENTORYTDKANAN[4], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[4], 50);
	TextDrawUseBox(INVENTORYTDKANAN[4], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[4], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[4], 0);

	INVENTORYTDKANAN[5] = TextDrawCreate(386.000000, 229.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[5], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[5], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[5], 39.500000, 6.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[5], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[5], 0);
	TextDrawAlignment(INVENTORYTDKANAN[5], 1);
	TextDrawColor(INVENTORYTDKANAN[5], 656886271);
	TextDrawBackgroundColor(INVENTORYTDKANAN[5], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[5], 50);
	TextDrawUseBox(INVENTORYTDKANAN[5], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[5], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[5], 0);

	INVENTORYTDKANAN[6] = TextDrawCreate(428.000000, 229.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[6], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[6], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[6], 39.500000, 6.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[6], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[6], 0);
	TextDrawAlignment(INVENTORYTDKANAN[6], 1);
	TextDrawColor(INVENTORYTDKANAN[6], 656886271);
	TextDrawBackgroundColor(INVENTORYTDKANAN[6], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[6], 50);
	TextDrawUseBox(INVENTORYTDKANAN[6], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[6], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[6], 0);

	INVENTORYTDKANAN[7] = TextDrawCreate(470.000000, 229.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[7], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[7], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[7], 39.500000, 6.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[7], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[7], 0);
	TextDrawAlignment(INVENTORYTDKANAN[7], 1);
	TextDrawColor(INVENTORYTDKANAN[7], 656886271);
	TextDrawBackgroundColor(INVENTORYTDKANAN[7], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[7], 50);
	TextDrawUseBox(INVENTORYTDKANAN[7], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[7], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[7], 0);

	INVENTORYTDKANAN[9] = TextDrawCreate(513.000000, 229.000000, "ld_bum:blkdot");
	TextDrawFont(INVENTORYTDKANAN[9], 4);
	TextDrawLetterSize(INVENTORYTDKANAN[9], 0.600000, 2.000000);
	TextDrawTextSize(INVENTORYTDKANAN[9], 39.500000, 6.500000);
	TextDrawSetOutline(INVENTORYTDKANAN[9], 1);
	TextDrawSetShadow(INVENTORYTDKANAN[9], 0);
	TextDrawAlignment(INVENTORYTDKANAN[9], 1);
	TextDrawColor(INVENTORYTDKANAN[9], 656886271);
	TextDrawBackgroundColor(INVENTORYTDKANAN[9], -1);
	TextDrawBoxColor(INVENTORYTDKANAN[9], 50);
	TextDrawUseBox(INVENTORYTDKANAN[9], 1);
	TextDrawSetProportional(INVENTORYTDKANAN[9], 1);
	TextDrawSetSelectable(INVENTORYTDKANAN[9], 0);

	//statikpemain
    StatikPemain[0] = TextDrawCreate(6.000, 5.000, "LD_SPAC:white");
    TextDrawTextSize(StatikPemain[0], 211.000, 20.000);
    TextDrawAlignment(StatikPemain[0], 1);
    TextDrawColor(StatikPemain[0], 65535);
    TextDrawSetShadow(StatikPemain[0], 0);
    TextDrawSetOutline(StatikPemain[0], 0);
    TextDrawBackgroundColor(StatikPemain[0], 255);
    TextDrawFont(StatikPemain[0], 4);
    TextDrawSetProportional(StatikPemain[0], 1);

    StatikPemain[1] = TextDrawCreate(7.500, 7.000, "LD_SPAC:white");
    TextDrawTextSize(StatikPemain[1], 207.000, 16.000);
    TextDrawAlignment(StatikPemain[1], 1);
    TextDrawColor(StatikPemain[1], 13055);
    TextDrawSetShadow(StatikPemain[1], 0);
    TextDrawSetOutline(StatikPemain[1], 0);
    TextDrawBackgroundColor(StatikPemain[1], 255);
    TextDrawFont(StatikPemain[1], 4);
    TextDrawSetProportional(StatikPemain[1], 1);

    StatikPemain[2] = TextDrawCreate(60.000, 5.000, "LD_SPAC:white");
    TextDrawTextSize(StatikPemain[2], 2.000, 20.000);
    TextDrawAlignment(StatikPemain[2], 1);
    TextDrawColor(StatikPemain[2], 65535);
    TextDrawSetShadow(StatikPemain[2], 0);
    TextDrawSetOutline(StatikPemain[2], 0);
    TextDrawBackgroundColor(StatikPemain[2], 255);
    TextDrawFont(StatikPemain[2], 4);
    TextDrawSetProportional(StatikPemain[2], 1);

    StatikPemain[3] = TextDrawCreate(112.000, 5.000, "LD_SPAC:white");
    TextDrawTextSize(StatikPemain[3], 2.000, 20.000);
    TextDrawAlignment(StatikPemain[3], 1);
    TextDrawColor(StatikPemain[3], 65535);
    TextDrawSetShadow(StatikPemain[3], 0);
    TextDrawSetOutline(StatikPemain[3], 0);
    TextDrawBackgroundColor(StatikPemain[3], 255);
    TextDrawFont(StatikPemain[3], 4);
    TextDrawSetProportional(StatikPemain[3], 1);

    StatikPemain[4] = TextDrawCreate(164.000, 5.000, "LD_SPAC:white");
    TextDrawTextSize(StatikPemain[4], 2.000, 20.000);
    TextDrawAlignment(StatikPemain[4], 1);
    TextDrawColor(StatikPemain[4], 65535);
    TextDrawSetShadow(StatikPemain[4], 0);
    TextDrawSetOutline(StatikPemain[4], 0);
    TextDrawBackgroundColor(StatikPemain[4], 255);
    TextDrawFont(StatikPemain[4], 4);
    TextDrawSetProportional(StatikPemain[4], 1);

    StatikPemain[5] = TextDrawCreate(21.000, 9.000, "Ping:");
    TextDrawLetterSize(StatikPemain[5], 0.180, 1.099);
    TextDrawAlignment(StatikPemain[5], 1);
    TextDrawColor(StatikPemain[5], -1);
    TextDrawSetShadow(StatikPemain[5], 0);
    TextDrawSetOutline(StatikPemain[5], 0);
    TextDrawBackgroundColor(StatikPemain[5], 150);
    TextDrawFont(StatikPemain[5], 1);
    TextDrawSetProportional(StatikPemain[5], 1);

    StatikPemain[6] = TextDrawCreate(41.000, 11.000, "100");
    TextDrawLetterSize(StatikPemain[6], 0.160, 0.899);
    TextDrawAlignment(StatikPemain[6], 2);
    TextDrawColor(StatikPemain[6], -1);
    TextDrawSetShadow(StatikPemain[6], 0);
    TextDrawSetOutline(StatikPemain[6], 0);
    TextDrawBackgroundColor(StatikPemain[6], 150);
    TextDrawFont(StatikPemain[6], 1);
    TextDrawSetProportional(StatikPemain[6], 1);

    StatikPemain[7] = TextDrawCreate(74.000, 9.000, "Fps:");
    TextDrawLetterSize(StatikPemain[7], 0.180, 1.099);
    TextDrawAlignment(StatikPemain[7], 1);
    TextDrawColor(StatikPemain[7], -1);
    TextDrawSetShadow(StatikPemain[7], 0);
    TextDrawSetOutline(StatikPemain[7], 0);
    TextDrawBackgroundColor(StatikPemain[7], 150);
    TextDrawFont(StatikPemain[7], 1);
    TextDrawSetProportional(StatikPemain[7], 1);

    StatikPemain[8] = TextDrawCreate(91.000, 11.000, "100");
    TextDrawLetterSize(StatikPemain[8], 0.160, 0.899);
    TextDrawAlignment(StatikPemain[8], 2);
    TextDrawColor(StatikPemain[8], -1);
    TextDrawSetShadow(StatikPemain[8], 0);
    TextDrawSetOutline(StatikPemain[8], 0);
    TextDrawBackgroundColor(StatikPemain[8], 150);
    TextDrawFont(StatikPemain[8], 1);
    TextDrawSetProportional(StatikPemain[8], 1);

    StatikPemain[9] = TextDrawCreate(127.000, 9.000, "Cpu:");
    TextDrawLetterSize(StatikPemain[9], 0.180, 1.099);
    TextDrawAlignment(StatikPemain[9], 1);
    TextDrawColor(StatikPemain[9], -1);
    TextDrawSetShadow(StatikPemain[9], 0);
    TextDrawSetOutline(StatikPemain[9], 0);
    TextDrawBackgroundColor(StatikPemain[9], 150);
    TextDrawFont(StatikPemain[9], 1);
    TextDrawSetProportional(StatikPemain[9], 1);

    StatikPemain[10] = TextDrawCreate(146.000, 11.000, "100");
    TextDrawLetterSize(StatikPemain[10], 0.160, 0.899);
    TextDrawAlignment(StatikPemain[10], 2);
    TextDrawColor(StatikPemain[10], -1);
    TextDrawSetShadow(StatikPemain[10], 0);
    TextDrawSetOutline(StatikPemain[10], 0);
    TextDrawBackgroundColor(StatikPemain[10], 150);
    TextDrawFont(StatikPemain[10], 1);
    TextDrawSetProportional(StatikPemain[10], 1);

    StatikPemain[11] = TextDrawCreate(178.000, 9.000, "Gpu:");
    TextDrawLetterSize(StatikPemain[11], 0.180, 1.099);
    TextDrawAlignment(StatikPemain[11], 1);
    TextDrawColor(StatikPemain[11], -1);
    TextDrawSetShadow(StatikPemain[11], 0);
    TextDrawSetOutline(StatikPemain[11], 0);
    TextDrawBackgroundColor(StatikPemain[11], 150);
    TextDrawFont(StatikPemain[11], 1);
    TextDrawSetProportional(StatikPemain[11], 1);

    StatikPemain[12] = TextDrawCreate(198.000, 11.000, "100");
    TextDrawLetterSize(StatikPemain[12], 0.160, 0.899);
    TextDrawAlignment(StatikPemain[12], 2);
    TextDrawColor(StatikPemain[12], -1);
    TextDrawSetShadow(StatikPemain[12], 0);
    TextDrawSetOutline(StatikPemain[12], 0);
    TextDrawBackgroundColor(StatikPemain[12], 150);
    TextDrawFont(StatikPemain[12], 1);
    TextDrawSetProportional(StatikPemain[12], 1);

	//
	DealerTD[0] = TextDrawCreate(179.000000, 364.000000, "ld_bum:blkdot");
	TextDrawFont(DealerTD[0], 4);
	TextDrawLetterSize(DealerTD[0], 0.600000, 2.000000);
	TextDrawTextSize(DealerTD[0], 68.000000, 45.000000);
	TextDrawSetOutline(DealerTD[0], 1);
	TextDrawSetShadow(DealerTD[0], 0);
	TextDrawAlignment(DealerTD[0], 1);
	TextDrawColor(DealerTD[0], 572732671);
	TextDrawBackgroundColor(DealerTD[0], 255);
	TextDrawBoxColor(DealerTD[0], 1687547186);
	TextDrawUseBox(DealerTD[0], 1);
	TextDrawSetProportional(DealerTD[0], 1);
	TextDrawSetSelectable(DealerTD[0], 0);

	DealerTD[1] = TextDrawCreate(181.000000, 367.000000, "ld_bum:blkdot");
	TextDrawFont(DealerTD[1], 4);
	TextDrawLetterSize(DealerTD[1], 0.600000, 2.000000);
	TextDrawTextSize(DealerTD[1], 63.500000, 39.500000);
	TextDrawSetOutline(DealerTD[1], 1);
	TextDrawSetShadow(DealerTD[1], 0);
	TextDrawAlignment(DealerTD[1], 1);
	TextDrawColor(DealerTD[1], -1);
	TextDrawBackgroundColor(DealerTD[1], 255);
	TextDrawBoxColor(DealerTD[1], 1687547186);
	TextDrawUseBox(DealerTD[1], 1);
	TextDrawSetProportional(DealerTD[1], 1);
	TextDrawSetSelectable(DealerTD[1], 1);

	DealerTD[2] = TextDrawCreate(205.000000, 376.000000, "<");
	TextDrawFont(DealerTD[2], 1);
	TextDrawLetterSize(DealerTD[2], 0.600000, 2.000000);
	TextDrawTextSize(DealerTD[2], 400.000000, 17.000000);
	TextDrawSetOutline(DealerTD[2], 0);
	TextDrawSetShadow(DealerTD[2], 0);
	TextDrawAlignment(DealerTD[2], 1);
	TextDrawColor(DealerTD[2], 572732671);
	TextDrawBackgroundColor(DealerTD[2], 255);
	TextDrawBoxColor(DealerTD[2], 50);
	TextDrawUseBox(DealerTD[2], 0);
	TextDrawSetProportional(DealerTD[2], 1);
	TextDrawSetSelectable(DealerTD[2], 0);

	DealerTD[3] = TextDrawCreate(426.000000, 364.000000, "ld_bum:blkdot");
	TextDrawFont(DealerTD[3], 4);
	TextDrawLetterSize(DealerTD[3], 0.600000, 2.000000);
	TextDrawTextSize(DealerTD[3], 68.000000, 45.000000);
	TextDrawSetOutline(DealerTD[3], 1);
	TextDrawSetShadow(DealerTD[3], 0);
	TextDrawAlignment(DealerTD[3], 1);
	TextDrawColor(DealerTD[3], 572732671);
	TextDrawBackgroundColor(DealerTD[3], 255);
	TextDrawBoxColor(DealerTD[3], 1687547186);
	TextDrawUseBox(DealerTD[3], 1);
	TextDrawSetProportional(DealerTD[3], 1);
	TextDrawSetSelectable(DealerTD[3], 0);

	DealerTD[4] = TextDrawCreate(428.000000, 367.000000, "ld_bum:blkdot");
	TextDrawFont(DealerTD[4], 4);
	TextDrawLetterSize(DealerTD[4], 0.600000, 2.000000);
	TextDrawTextSize(DealerTD[4], 63.500000, 39.500000);
	TextDrawSetOutline(DealerTD[4], 1);
	TextDrawSetShadow(DealerTD[4], 0);
	TextDrawAlignment(DealerTD[4], 1);
	TextDrawColor(DealerTD[4], -1);
	TextDrawBackgroundColor(DealerTD[4], 255);
	TextDrawBoxColor(DealerTD[4], 1687547186);
	TextDrawUseBox(DealerTD[4], 1);
	TextDrawSetProportional(DealerTD[4], 1);
	TextDrawSetSelectable(DealerTD[4], 1);

	DealerTD[5] = TextDrawCreate(451.000000, 376.000000, ">");
	TextDrawFont(DealerTD[5], 1);
	TextDrawLetterSize(DealerTD[5], 0.600000, 2.000000);
	TextDrawTextSize(DealerTD[5], 400.000000, 17.000000);
	TextDrawSetOutline(DealerTD[5], 0);
	TextDrawSetShadow(DealerTD[5], 0);
	TextDrawAlignment(DealerTD[5], 1);
	TextDrawColor(DealerTD[5], 572732671);
	TextDrawBackgroundColor(DealerTD[5], 255);
	TextDrawBoxColor(DealerTD[5], 50);
	TextDrawUseBox(DealerTD[5], 0);
	TextDrawSetProportional(DealerTD[5], 1);
	TextDrawSetSelectable(DealerTD[5], 0);

	DealerTD[6] = TextDrawCreate(267.000000, 344.000000, "ld_bum:blkdot");
	TextDrawFont(DealerTD[6], 4);
	TextDrawLetterSize(DealerTD[6], 0.600000, 2.000000);
	TextDrawTextSize(DealerTD[6], 135.500000, 103.500000);
	TextDrawSetOutline(DealerTD[6], 1);
	TextDrawSetShadow(DealerTD[6], 0);
	TextDrawAlignment(DealerTD[6], 2);
	TextDrawColor(DealerTD[6], 572732671);
	TextDrawBackgroundColor(DealerTD[6], 255);
	TextDrawBoxColor(DealerTD[6], 1687547186);
	TextDrawUseBox(DealerTD[6], 1);
	TextDrawSetProportional(DealerTD[6], 1);
	TextDrawSetSelectable(DealerTD[6], 0);

	DealerTD[7] = TextDrawCreate(361.000000, 359.000000, "Model/[Bagasi]");
	TextDrawFont(DealerTD[7], 1);
	TextDrawLetterSize(DealerTD[7], 0.187499, 0.850000);
	TextDrawTextSize(DealerTD[7], 400.000000, 17.000000);
	TextDrawSetOutline(DealerTD[7], 1);
	TextDrawSetShadow(DealerTD[7], 0);
	TextDrawAlignment(DealerTD[7], 3);
	TextDrawColor(DealerTD[7], -1);
	TextDrawBackgroundColor(DealerTD[7], 255);
	TextDrawBoxColor(DealerTD[7], 50);
	TextDrawUseBox(DealerTD[7], 0);
	TextDrawSetProportional(DealerTD[7], 1);
	TextDrawSetSelectable(DealerTD[7], 0);

	DealerTD[8] = TextDrawCreate(392.000000, 338.000000, "- VEHICLE INFORMATION -");
	TextDrawFont(DealerTD[8], 3);
	TextDrawLetterSize(DealerTD[8], 0.283332, 1.100000);
	TextDrawTextSize(DealerTD[8], 400.000000, 17.000000);
	TextDrawSetOutline(DealerTD[8], 1);
	TextDrawSetShadow(DealerTD[8], 0);
	TextDrawAlignment(DealerTD[8], 3);
	TextDrawColor(DealerTD[8], -1);
	TextDrawBackgroundColor(DealerTD[8], 255);
	TextDrawBoxColor(DealerTD[8], 50);
	TextDrawUseBox(DealerTD[8], 0);
	TextDrawSetProportional(DealerTD[8], 1);
	TextDrawSetSelectable(DealerTD[8], 0);

	DealerTD[9] = TextDrawCreate(344.000000, 390.000000, "Harga");
	TextDrawFont(DealerTD[9], 1);
	TextDrawLetterSize(DealerTD[9], 0.224998, 0.950000);
	TextDrawTextSize(DealerTD[9], 400.000000, 17.000000);
	TextDrawSetOutline(DealerTD[9], 1);
	TextDrawSetShadow(DealerTD[9], 0);
	TextDrawAlignment(DealerTD[9], 3);
	TextDrawColor(DealerTD[9], -1);
	TextDrawBackgroundColor(DealerTD[9], 255);
	TextDrawBoxColor(DealerTD[9], 50);
	TextDrawUseBox(DealerTD[9], 0);
	TextDrawSetProportional(DealerTD[9], 1);
	TextDrawSetSelectable(DealerTD[9], 0);

	DealerTD[10] = TextDrawCreate(268.000000, 424.000000, "ld_bum:blkdot");
	TextDrawFont(DealerTD[10], 4);
	TextDrawLetterSize(DealerTD[10], 0.600000, 2.000000);
	TextDrawTextSize(DealerTD[10], 133.500000, 22.500000);
	TextDrawSetOutline(DealerTD[10], 1);
	TextDrawSetShadow(DealerTD[10], 0);
	TextDrawAlignment(DealerTD[10], 1);
	TextDrawColor(DealerTD[10], 255);
	TextDrawBackgroundColor(DealerTD[10], 255);
	TextDrawBoxColor(DealerTD[10], 1687547186);
	TextDrawUseBox(DealerTD[10], 1);
	TextDrawSetProportional(DealerTD[10], 1);
	TextDrawSetSelectable(DealerTD[10], 0);

	DealerTD[11] = TextDrawCreate(368.000000, 428.000000, "BUY");
	TextDrawFont(DealerTD[11], 1);
	TextDrawLetterSize(DealerTD[11], 0.366665, 1.700000);
	TextDrawTextSize(DealerTD[11], 212.000000, 61.500000);
	TextDrawSetOutline(DealerTD[11], 0);
	TextDrawSetShadow(DealerTD[11], 0);
	TextDrawAlignment(DealerTD[11], 2);
	TextDrawColor(DealerTD[11], -1);
	TextDrawBackgroundColor(DealerTD[11], 255);
	TextDrawBoxColor(DealerTD[11], 9109759);
	TextDrawUseBox(DealerTD[11], 1);
	TextDrawSetProportional(DealerTD[11], 1);
	TextDrawSetSelectable(DealerTD[11], 1);

	DealerTD[12] = TextDrawCreate(301.000000, 428.000000, "EXIT");
	TextDrawFont(DealerTD[12], 1);
	TextDrawLetterSize(DealerTD[12], 0.366665, 1.700000);
	TextDrawTextSize(DealerTD[12], 212.000000, 61.000000);
	TextDrawSetOutline(DealerTD[12], 0);
	TextDrawSetShadow(DealerTD[12], 0);
	TextDrawAlignment(DealerTD[12], 2);
	TextDrawColor(DealerTD[12], -1);
	TextDrawBackgroundColor(DealerTD[12], 255);
	TextDrawBoxColor(DealerTD[12], -16776961);
	TextDrawUseBox(DealerTD[12], 1);
	TextDrawSetProportional(DealerTD[12], 1);
	TextDrawSetSelectable(DealerTD[12], 1);

	KarungTD[0] = TextDrawCreate(-6.000000, -25.000000, "ld_bum:blkdot");
    TextDrawFont(KarungTD[0], 4);
    TextDrawLetterSize(KarungTD[0], 0.600000, 2.000000);
    TextDrawTextSize(KarungTD[0], 735.000000, 567.500000);
    TextDrawSetOutline(KarungTD[0], 1);
    TextDrawSetShadow(KarungTD[0], 0);
    TextDrawAlignment(KarungTD[0], 1);
    TextDrawColor(KarungTD[0], 255);
    TextDrawBackgroundColor(KarungTD[0], 255);
    TextDrawBoxColor(KarungTD[0], 50);
    TextDrawUseBox(KarungTD[0], 1);
    TextDrawSetProportional(KarungTD[0], 1);
    TextDrawSetSelectable(KarungTD[0], 0);

    KarungTD[1] = TextDrawCreate(231.000000, 212.000000, "KAMU DI KARUNGI!");
    TextDrawFont(KarungTD[1], 1);
    TextDrawLetterSize(KarungTD[1], 0.600000, 2.000000);
    TextDrawTextSize(KarungTD[1], 494.500000, 17.000000);
    TextDrawSetOutline(KarungTD[1], 0);
    TextDrawSetShadow(KarungTD[1], 0);
    TextDrawAlignment(KarungTD[1], 1);
    TextDrawColor(KarungTD[1], -16776961);
    TextDrawBackgroundColor(KarungTD[1], 255);
    TextDrawBoxColor(KarungTD[1], 50);
    TextDrawUseBox(KarungTD[1], 0);
    TextDrawSetProportional(KarungTD[1], 1);
    TextDrawSetSelectable(KarungTD[1], 0);


	//  Server restart and countdown
    gServerTextdraws[1] = TextDrawCreate(22.005966, 209.766693, "_");
    TextDrawLetterSize(gServerTextdraws[1], 0.263191, 1.156665);
    TextDrawAlignment(gServerTextdraws[1], 1);
    TextDrawColor(gServerTextdraws[1], -1);
    TextDrawSetShadow(gServerTextdraws[1], 0);
    TextDrawSetOutline(gServerTextdraws[1], 1);
    TextDrawBackgroundColor(gServerTextdraws[1], 255);
    TextDrawFont(gServerTextdraws[1], 3);
    TextDrawSetProportional(gServerTextdraws[1], 1);
    TextDrawSetShadow(gServerTextdraws[1], 0);

	/*//KARAKTER INFO
	KARAKTER_INFO[0] = TextDrawCreate(540.000, 430.000, "LD_SPAC:white");
 	TextDrawTextSize(KARAKTER_INFO[0], 80.000, 13.000);
 	TextDrawAlignment(KARAKTER_INFO[0], 1);
 	TextDrawColor(KARAKTER_INFO[0], 572732671);
 	TextDrawSetShadow(KARAKTER_INFO[0], 0);
 	TextDrawSetOutline(KARAKTER_INFO[0], 0);
 	TextDrawBackgroundColor(KARAKTER_INFO[0], 255);
 	TextDrawFont(KARAKTER_INFO[0], 4);
 	TextDrawSetProportional(KARAKTER_INFO[0], 1);

 	KARAKTER_INFO[1] = TextDrawCreate(532.000, 427.000, "LD_BEAT:chit");
 	TextDrawTextSize(KARAKTER_INFO[1], 15.000, 19.000);
 	TextDrawAlignment(KARAKTER_INFO[1], 1);
 	TextDrawColor(KARAKTER_INFO[1], 572732671);
 	TextDrawSetShadow(KARAKTER_INFO[1], 0);
 	TextDrawSetOutline(KARAKTER_INFO[1], 0);
 	TextDrawBackgroundColor(KARAKTER_INFO[1], 255);
 	TextDrawFont(KARAKTER_INFO[1], 4);
 	TextDrawSetProportional(KARAKTER_INFO[1], 1);

 	KARAKTER_INFO[2] = TextDrawCreate(613.000, 427.000, "LD_BEAT:chit");
 	TextDrawTextSize(KARAKTER_INFO[2], 15.000, 19.000);
 	TextDrawAlignment(KARAKTER_INFO[2], 1);
 	TextDrawColor(KARAKTER_INFO[2], 572732671);
 	TextDrawSetShadow(KARAKTER_INFO[2], 0);
 	TextDrawSetOutline(KARAKTER_INFO[2], 0);
 	TextDrawBackgroundColor(KARAKTER_INFO[2], 255);
 	TextDrawFont(KARAKTER_INFO[2], 4);
 	TextDrawSetProportional(KARAKTER_INFO[2], 1);

 	KARAKTER_INFO[3] = TextDrawCreate(542.000, 431.000, "O");
 	TextDrawLetterSize(KARAKTER_INFO[3], 0.108, 0.588);
 	TextDrawAlignment(KARAKTER_INFO[3], 1);
 	TextDrawColor(KARAKTER_INFO[3], -1);
 	TextDrawSetShadow(KARAKTER_INFO[3], 0);
 	TextDrawSetOutline(KARAKTER_INFO[3], 0);
 	TextDrawBackgroundColor(KARAKTER_INFO[3], 150);
 	TextDrawFont(KARAKTER_INFO[3], 1);
 	TextDrawSetProportional(KARAKTER_INFO[3], 1);

 	KARAKTER_INFO[4] = TextDrawCreate(541.000, 435.000, "LD_SPAC:white");
 	TextDrawTextSize(KARAKTER_INFO[4], 6.000, 5.000);
 	TextDrawAlignment(KARAKTER_INFO[4], 1);
 	TextDrawColor(KARAKTER_INFO[4], -1);
 	TextDrawSetShadow(KARAKTER_INFO[4], 0);
 	TextDrawSetOutline(KARAKTER_INFO[4], 0);
 	TextDrawBackgroundColor(KARAKTER_INFO[4], 255);
 	TextDrawFont(KARAKTER_INFO[4], 4);
 	TextDrawSetProportional(KARAKTER_INFO[4], 1);*/

	Devinatm[0] = TextDrawCreate(173.000, 102.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[0], 0.479, 1.120);
	TextDrawTextSize(Devinatm[0], 285.000, 243.000);
	TextDrawAlignment(Devinatm[0], 0);
	TextDrawColor(Devinatm[0], 656943615);
	TextDrawSetShadow(Devinatm[0], 0);
	TextDrawSetOutline(Devinatm[0], 0);
	TextDrawBackgroundColor(Devinatm[0], 255);
	TextDrawFont(Devinatm[0], 4);
	TextDrawSetProportional(Devinatm[0], 1);

	Devinatm[1] = TextDrawCreate(186.000, 111.000, "StreetHome");
	TextDrawLetterSize(Devinatm[1], 0.250, 1.399);
	TextDrawTextSize(Devinatm[1], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[1], 0);
	TextDrawColor(Devinatm[1], -1);
	TextDrawSetShadow(Devinatm[1], 0);
	TextDrawSetOutline(Devinatm[1], 0);
	TextDrawBackgroundColor(Devinatm[1], 150);
	TextDrawFont(Devinatm[1], 1);
	TextDrawSetProportional(Devinatm[1], 1);

	Devinatm[2] = TextDrawCreate(185.000, 122.000, "BANKING");
	TextDrawLetterSize(Devinatm[2], 0.259, 1.399);
	TextDrawTextSize(Devinatm[2], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[2], 0);
	TextDrawColor(Devinatm[2], 572732671);
	TextDrawSetShadow(Devinatm[2], 0);
	TextDrawSetOutline(Devinatm[2], 0);
	TextDrawBackgroundColor(Devinatm[2], 150);
	TextDrawFont(Devinatm[2], 1);
	TextDrawSetProportional(Devinatm[2], 1);

	Devinatm[3] = TextDrawCreate(177.000, 141.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[3], 0.479, 1.120);
	TextDrawTextSize(Devinatm[3], 56.000, 1.000);
	TextDrawAlignment(Devinatm[3], 0);
	TextDrawColor(Devinatm[3], -2139062017);
	TextDrawSetShadow(Devinatm[3], 0);
	TextDrawSetOutline(Devinatm[3], 0);
	TextDrawBackgroundColor(Devinatm[3], 255);
	TextDrawFont(Devinatm[3], 4);
	TextDrawSetProportional(Devinatm[3], 1);

	Devinatm[4] = TextDrawCreate(182.000, 143.000, "LD_BEAT:chit");
	TextDrawLetterSize(Devinatm[4], 0.479, 1.120);
	TextDrawTextSize(Devinatm[4], 45.000, 45.000);
	TextDrawAlignment(Devinatm[4], 0);
	TextDrawColor(Devinatm[4], 572732671);
	TextDrawSetShadow(Devinatm[4], 0);
	TextDrawSetOutline(Devinatm[4], 0);
	TextDrawBackgroundColor(Devinatm[4], 255);
	TextDrawFont(Devinatm[4], 4);
	TextDrawSetProportional(Devinatm[4], 1);

	Devinatm[5] = TextDrawCreate(196.000, 152.000, "LD_BEAT:chit");
	TextDrawLetterSize(Devinatm[5], 0.479, 1.120);
	TextDrawTextSize(Devinatm[5], 16.000, 16.000);
	TextDrawAlignment(Devinatm[5], 0);
	TextDrawColor(Devinatm[5], -1);
	TextDrawSetShadow(Devinatm[5], 0);
	TextDrawSetOutline(Devinatm[5], 0);
	TextDrawBackgroundColor(Devinatm[5], 255);
	TextDrawFont(Devinatm[5], 4);
	TextDrawSetProportional(Devinatm[5], 1);

	Devinatm[6] = TextDrawCreate(191.000, 162.000, "LD_BEAT:chit");
	TextDrawLetterSize(Devinatm[6], 0.479, 1.120);
	TextDrawTextSize(Devinatm[6], 27.000, 16.000);
	TextDrawAlignment(Devinatm[6], 0);
	TextDrawColor(Devinatm[6], -1);
	TextDrawSetShadow(Devinatm[6], 0);
	TextDrawSetOutline(Devinatm[6], 0);
	TextDrawBackgroundColor(Devinatm[6], 255);
	TextDrawFont(Devinatm[6], 4);
	TextDrawSetProportional(Devinatm[6], 1);

	Devinatm[7] = TextDrawCreate(181.000, 189.000, "Dixie Vanitas");
	TextDrawLetterSize(Devinatm[7], 0.158, 1.399);
	TextDrawTextSize(Devinatm[7], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[7], 0);
	TextDrawColor(Devinatm[7], -1);
	TextDrawSetShadow(Devinatm[7], 0);
	TextDrawSetOutline(Devinatm[7], 0);
	TextDrawBackgroundColor(Devinatm[7], 150);
	TextDrawFont(Devinatm[7], 1);
	TextDrawSetProportional(Devinatm[7], 1);

	Devinatm[8] = TextDrawCreate(177.000, 212.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[8], 0.479, 1.120);
	TextDrawTextSize(Devinatm[8], 57.000, 1.000);
	TextDrawAlignment(Devinatm[8], 0);
	TextDrawColor(Devinatm[8], -2139062017);
	TextDrawSetShadow(Devinatm[8], 0);
	TextDrawSetOutline(Devinatm[8], 0);
	TextDrawBackgroundColor(Devinatm[8], 255);
	TextDrawFont(Devinatm[8], 4);
	TextDrawSetProportional(Devinatm[8], 1);

	Devinatm[9] = TextDrawCreate(237.000, 109.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[9], 0.479, 1.120);
	TextDrawTextSize(Devinatm[9], 1.000, 198.000);
	TextDrawAlignment(Devinatm[9], 0);
	TextDrawColor(Devinatm[9], -1448498689);
	TextDrawSetShadow(Devinatm[9], 0);
	TextDrawSetOutline(Devinatm[9], 0);
	TextDrawBackgroundColor(Devinatm[9], 255);
	TextDrawFont(Devinatm[9], 4);
	TextDrawSetProportional(Devinatm[9], 1);

	Devinatm[10] = TextDrawCreate(245.000, 117.000, "Main Account");
	TextDrawLetterSize(Devinatm[10], 0.300, 1.699);
	TextDrawTextSize(Devinatm[10], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[10], 0);
	TextDrawColor(Devinatm[10], -1);
	TextDrawSetShadow(Devinatm[10], 0);
	TextDrawSetOutline(Devinatm[10], 0);
	TextDrawBackgroundColor(Devinatm[10], 150);
	TextDrawFont(Devinatm[10], 1);
	TextDrawSetProportional(Devinatm[10], 1);

	Devinatm[11] = TextDrawCreate(243.000, 138.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[11], 0.479, 1.120);
	TextDrawTextSize(Devinatm[11], 91.000, 54.000);
	TextDrawAlignment(Devinatm[11], 0);
	TextDrawColor(Devinatm[11], 572732671);
	TextDrawSetShadow(Devinatm[11], 0);
	TextDrawSetOutline(Devinatm[11], 0);
	TextDrawBackgroundColor(Devinatm[11], 255);
	TextDrawFont(Devinatm[11], 4);
	TextDrawSetProportional(Devinatm[11], 1);

	Devinatm[12] = TextDrawCreate(243.000, 160.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[12], 0.479, 1.120);
	TextDrawTextSize(Devinatm[12], 91.000, 1.000);
	TextDrawAlignment(Devinatm[12], 0);
	TextDrawColor(Devinatm[12], -1);
	TextDrawSetShadow(Devinatm[12], 0);
	TextDrawSetOutline(Devinatm[12], 0);
	TextDrawBackgroundColor(Devinatm[12], 255);
	TextDrawFont(Devinatm[12], 4);
	TextDrawSetProportional(Devinatm[12], 1);

	Devinatm[13] = TextDrawCreate(243.000, 176.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[13], 0.479, 1.120);
	TextDrawTextSize(Devinatm[13], 91.000, 1.000);
	TextDrawAlignment(Devinatm[13], 0);
	TextDrawColor(Devinatm[13], -1);
	TextDrawSetShadow(Devinatm[13], 0);
	TextDrawSetOutline(Devinatm[13], 0);
	TextDrawBackgroundColor(Devinatm[13], 255);
	TextDrawFont(Devinatm[13], 4);
	TextDrawSetProportional(Devinatm[13], 1);

	Devinatm[14] = TextDrawCreate(246.000, 141.000, "Classic Card");
	TextDrawLetterSize(Devinatm[14], 0.170, 1.098);
	TextDrawTextSize(Devinatm[14], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[14], 0);
	TextDrawColor(Devinatm[14], -1);
	TextDrawSetShadow(Devinatm[14], 0);
	TextDrawSetOutline(Devinatm[14], 0);
	TextDrawBackgroundColor(Devinatm[14], 150);
	TextDrawFont(Devinatm[14], 1);
	TextDrawSetProportional(Devinatm[14], 1);

	Devinatm[15] = TextDrawCreate(252.000, 162.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[15], 0.479, 1.120);
	TextDrawTextSize(Devinatm[15], 4.000, 8.000);
	TextDrawAlignment(Devinatm[15], 0);
	TextDrawColor(Devinatm[15], -626712321);
	TextDrawSetShadow(Devinatm[15], 0);
	TextDrawSetOutline(Devinatm[15], 0);
	TextDrawBackgroundColor(Devinatm[15], 255);
	TextDrawFont(Devinatm[15], 4);
	TextDrawSetProportional(Devinatm[15], 1);

	Devinatm[16] = TextDrawCreate(252.000, 160.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[16], 0.479, 1.120);
	TextDrawTextSize(Devinatm[16], 19.000, 4.000);
	TextDrawAlignment(Devinatm[16], 0);
	TextDrawColor(Devinatm[16], -626712321);
	TextDrawSetShadow(Devinatm[16], 0);
	TextDrawSetOutline(Devinatm[16], 0);
	TextDrawBackgroundColor(Devinatm[16], 255);
	TextDrawFont(Devinatm[16], 4);
	TextDrawSetProportional(Devinatm[16], 1);

	Devinatm[17] = TextDrawCreate(267.000, 162.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[17], 0.479, 1.120);
	TextDrawTextSize(Devinatm[17], 4.000, 8.000);
	TextDrawAlignment(Devinatm[17], 0);
	TextDrawColor(Devinatm[17], -626712321);
	TextDrawSetShadow(Devinatm[17], 0);
	TextDrawSetOutline(Devinatm[17], 0);
	TextDrawBackgroundColor(Devinatm[17], 255);
	TextDrawFont(Devinatm[17], 4);
	TextDrawSetProportional(Devinatm[17], 1);

	Devinatm[18] = TextDrawCreate(257.000, 166.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[18], 0.479, 1.120);
	TextDrawTextSize(Devinatm[18], 8.000, 4.000);
	TextDrawAlignment(Devinatm[18], 0);
	TextDrawColor(Devinatm[18], -626712321);
	TextDrawSetShadow(Devinatm[18], 0);
	TextDrawSetOutline(Devinatm[18], 0);
	TextDrawBackgroundColor(Devinatm[18], 255);
	TextDrawFont(Devinatm[18], 4);
	TextDrawSetProportional(Devinatm[18], 1);

	Devinatm[19] = TextDrawCreate(252.000, 171.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[19], 0.479, 1.120);
	TextDrawTextSize(Devinatm[19], 4.000, 5.000);
	TextDrawAlignment(Devinatm[19], 0);
	TextDrawColor(Devinatm[19], -626712321);
	TextDrawSetShadow(Devinatm[19], 0);
	TextDrawSetOutline(Devinatm[19], 0);
	TextDrawBackgroundColor(Devinatm[19], 255);
	TextDrawFont(Devinatm[19], 4);
	TextDrawSetProportional(Devinatm[19], 1);

	Devinatm[20] = TextDrawCreate(252.000, 172.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[20], 0.479, 1.120);
	TextDrawTextSize(Devinatm[20], 16.000, 5.000);
	TextDrawAlignment(Devinatm[20], 0);
	TextDrawColor(Devinatm[20], -626712321);
	TextDrawSetShadow(Devinatm[20], 0);
	TextDrawSetOutline(Devinatm[20], 0);
	TextDrawBackgroundColor(Devinatm[20], 255);
	TextDrawFont(Devinatm[20], 4);
	TextDrawSetProportional(Devinatm[20], 1);

	Devinatm[21] = TextDrawCreate(267.000, 172.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[21], 0.479, 1.120);
	TextDrawTextSize(Devinatm[21], 4.000, 5.000);
	TextDrawAlignment(Devinatm[21], 0);
	TextDrawColor(Devinatm[21], -626712321);
	TextDrawSetShadow(Devinatm[21], 0);
	TextDrawSetOutline(Devinatm[21], 0);
	TextDrawBackgroundColor(Devinatm[21], 255);
	TextDrawFont(Devinatm[21], 4);
	TextDrawSetProportional(Devinatm[21], 1);

	Devinatm[22] = TextDrawCreate(298.000, 178.000, "MANDIRI");
	TextDrawLetterSize(Devinatm[22], 0.250, 1.398);
	TextDrawTextSize(Devinatm[22], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[22], 0);
	TextDrawColor(Devinatm[22], -1);
	TextDrawSetShadow(Devinatm[22], 0);
	TextDrawSetOutline(Devinatm[22], 0);
	TextDrawBackgroundColor(Devinatm[22], 150);
	TextDrawFont(Devinatm[22], 1);
	TextDrawSetProportional(Devinatm[22], 1);

	Devinatm[23] = TextDrawCreate(345.000, 132.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[23], 0.479, 1.120);
	TextDrawTextSize(Devinatm[23], 88.000, 189.000);
	TextDrawAlignment(Devinatm[23], 0);
	TextDrawColor(Devinatm[23], 842216703);
	TextDrawSetShadow(Devinatm[23], 0);
	TextDrawSetOutline(Devinatm[23], 0);
	TextDrawBackgroundColor(Devinatm[23], 255);
	TextDrawFont(Devinatm[23], 4);
	TextDrawSetProportional(Devinatm[23], 1);

	Devinatm[24] = TextDrawCreate(365.000, 160.000, "ATM MENU");
	TextDrawLetterSize(Devinatm[24], 0.238, 1.398);
	TextDrawTextSize(Devinatm[24], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[24], 0);
	TextDrawColor(Devinatm[24], -1);
	TextDrawSetShadow(Devinatm[24], 0);
	TextDrawSetOutline(Devinatm[24], 0);
	TextDrawBackgroundColor(Devinatm[24], 150);
	TextDrawFont(Devinatm[24], 1);
	TextDrawSetProportional(Devinatm[24], 1);

	Devinatm[25] = TextDrawCreate(241.000, 211.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[25], 0.479, 1.120);
	TextDrawTextSize(Devinatm[25], 94.000, -1.000);
	TextDrawAlignment(Devinatm[25], 0);
	TextDrawColor(Devinatm[25], -1448498689);
	TextDrawSetShadow(Devinatm[25], 0);
	TextDrawSetOutline(Devinatm[25], 0);
	TextDrawBackgroundColor(Devinatm[25], 255);
	TextDrawFont(Devinatm[25], 4);
	TextDrawSetProportional(Devinatm[25], 1);

	Devinatm[26] = TextDrawCreate(243.000, 214.000, "Informations");
	TextDrawLetterSize(Devinatm[26], 0.259, 1.398);
	TextDrawTextSize(Devinatm[26], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[26], 0);
	TextDrawColor(Devinatm[26], -1);
	TextDrawSetShadow(Devinatm[26], 0);
	TextDrawSetOutline(Devinatm[26], 0);
	TextDrawBackgroundColor(Devinatm[26], 150);
	TextDrawFont(Devinatm[26], 1);
	TextDrawSetProportional(Devinatm[26], 1);

	Devinatm[27] = TextDrawCreate(243.000, 236.000, "Balance");
	TextDrawLetterSize(Devinatm[27], 0.238, 1.297);
	TextDrawTextSize(Devinatm[27], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[27], 0);
	TextDrawColor(Devinatm[27], -1);
	TextDrawSetShadow(Devinatm[27], 0);
	TextDrawSetOutline(Devinatm[27], 0);
	TextDrawBackgroundColor(Devinatm[27], 150);
	TextDrawFont(Devinatm[27], 1);
	TextDrawSetProportional(Devinatm[27], 1);

	Devinatm[28] = TextDrawCreate(243.000, 257.000, "No. Rek");
	TextDrawLetterSize(Devinatm[28], 0.238, 1.297);
	TextDrawTextSize(Devinatm[28], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[28], 0);
	TextDrawColor(Devinatm[28], -1);
	TextDrawSetShadow(Devinatm[28], 0);
	TextDrawSetOutline(Devinatm[28], 0);
	TextDrawBackgroundColor(Devinatm[28], 150);
	TextDrawFont(Devinatm[28], 1);
	TextDrawSetProportional(Devinatm[28], 1);

	Devinatm[29] = TextDrawCreate(243.000, 278.000, "Type");
	TextDrawLetterSize(Devinatm[29], 0.238, 1.297);
	TextDrawTextSize(Devinatm[29], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[29], 0);
	TextDrawColor(Devinatm[29], -1);
	TextDrawSetShadow(Devinatm[29], 0);
	TextDrawSetOutline(Devinatm[29], 0);
	TextDrawBackgroundColor(Devinatm[29], 150);
	TextDrawFont(Devinatm[29], 1);
	TextDrawSetProportional(Devinatm[29], 1);

	Devinatm[30] = TextDrawCreate(297.000, 237.000, "$2,000");
	TextDrawLetterSize(Devinatm[30], 0.238, 1.297);
	TextDrawTextSize(Devinatm[30], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[30], 0);
	TextDrawColor(Devinatm[30], -1);
	TextDrawSetShadow(Devinatm[30], 0);
	TextDrawSetOutline(Devinatm[30], 0);
	TextDrawBackgroundColor(Devinatm[30], 150);
	TextDrawFont(Devinatm[30], 1);
	TextDrawSetProportional(Devinatm[30], 1);

	Devinatm[31] = TextDrawCreate(297.000, 257.000, "479768");
	TextDrawLetterSize(Devinatm[31], 0.238, 1.297);
	TextDrawTextSize(Devinatm[31], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[31], 0);
	TextDrawColor(Devinatm[31], -1);
	TextDrawSetShadow(Devinatm[31], 0);
	TextDrawSetOutline(Devinatm[31], 0);
	TextDrawBackgroundColor(Devinatm[31], 150);
	TextDrawFont(Devinatm[31], 1);
	TextDrawSetProportional(Devinatm[31], 1);

	Devinatm[32] = TextDrawCreate(297.000, 279.000, "Mandiri");
	TextDrawLetterSize(Devinatm[32], 0.238, 1.297);
	TextDrawTextSize(Devinatm[32], 1280.000, 1280.000);
	TextDrawAlignment(Devinatm[32], 0);
	TextDrawColor(Devinatm[32], -1);
	TextDrawSetShadow(Devinatm[32], 0);
	TextDrawSetOutline(Devinatm[32], 0);
	TextDrawBackgroundColor(Devinatm[32], 150);
	TextDrawFont(Devinatm[32], 1);
	TextDrawSetProportional(Devinatm[32], 1);

	Devinatm[33] = TextDrawCreate(349.000, 177.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[33], 0.479, 1.120);
	TextDrawTextSize(Devinatm[33], 80.000, 28.000);
	TextDrawAlignment(Devinatm[33], 0);
	TextDrawColor(Devinatm[33], 572732671);
	TextDrawSetShadow(Devinatm[33], 0);
	TextDrawSetOutline(Devinatm[33], 0);
	TextDrawBackgroundColor(Devinatm[33], 255);
	TextDrawFont(Devinatm[33], 4);
	TextDrawSetProportional(Devinatm[33], 1);

	Devinatm[34] = TextDrawCreate(349.000, 216.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[34], 0.479, 1.120);
	TextDrawTextSize(Devinatm[34], 80.000, 28.000);
	TextDrawAlignment(Devinatm[34], 0);
	TextDrawColor(Devinatm[34], 572732671);
	TextDrawSetShadow(Devinatm[34], 0);
	TextDrawSetOutline(Devinatm[34], 0);
	TextDrawBackgroundColor(Devinatm[34], 255);
	TextDrawFont(Devinatm[34], 4);
	TextDrawSetProportional(Devinatm[34], 1);

	Devinatm[35] = TextDrawCreate(349.000, 254.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[35], 0.479, 1.120);
	TextDrawTextSize(Devinatm[35], 80.000, 28.000);
	TextDrawAlignment(Devinatm[35], 0);
	TextDrawColor(Devinatm[35], 572732671);
	TextDrawSetShadow(Devinatm[35], 0);
	TextDrawSetOutline(Devinatm[35], 0);
	TextDrawBackgroundColor(Devinatm[35], 255);
	TextDrawFont(Devinatm[35], 4);
	TextDrawSetProportional(Devinatm[35], 1);

	Devinatm[36] = TextDrawCreate(365.000, 183.000, "WITHDRAW");
	TextDrawLetterSize(Devinatm[36], 0.259, 1.598);
	TextDrawTextSize(Devinatm[36], 466.000, 12.000);
	TextDrawAlignment(Devinatm[36], 0);
	TextDrawColor(Devinatm[36], -1);
	TextDrawSetShadow(Devinatm[36], 0);
	TextDrawSetOutline(Devinatm[36], 0);
	TextDrawBackgroundColor(Devinatm[36], 150);
	TextDrawFont(Devinatm[36], 1);
	TextDrawSetProportional(Devinatm[36], 1);
	TextDrawSetSelectable(Devinatm[36], 1);

	Devinatm[37] = TextDrawCreate(370.000, 222.000, "DEPOSIT");
	TextDrawLetterSize(Devinatm[37], 0.259, 1.598);
	TextDrawTextSize(Devinatm[37], 466.000, 12.000);
	TextDrawAlignment(Devinatm[37], 0);
	TextDrawColor(Devinatm[37], -1);
	TextDrawSetShadow(Devinatm[37], 0);
	TextDrawSetOutline(Devinatm[37], 0);
	TextDrawBackgroundColor(Devinatm[37], 150);
	TextDrawFont(Devinatm[37], 1);
	TextDrawSetProportional(Devinatm[37], 1);
	TextDrawSetSelectable(Devinatm[37], 1);

	Devinatm[38] = TextDrawCreate(367.000, 260.000, "TRANSFER");
	TextDrawLetterSize(Devinatm[38], 0.259, 1.598);
	TextDrawTextSize(Devinatm[38], 466.000, 12.000);
	TextDrawAlignment(Devinatm[38], 0);
	TextDrawColor(Devinatm[38], -1);
	TextDrawSetShadow(Devinatm[38], 0);
	TextDrawSetOutline(Devinatm[38], 0);
	TextDrawBackgroundColor(Devinatm[38], 150);
	TextDrawFont(Devinatm[38], 1);
	TextDrawSetProportional(Devinatm[38], 1);
	TextDrawSetSelectable(Devinatm[38], 1);

	Devinatm[39] = TextDrawCreate(186.000, 290.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[39], 0.479, 1.120);
	TextDrawTextSize(Devinatm[39], 7.000, -2.000);
	TextDrawAlignment(Devinatm[39], 0);
	TextDrawColor(Devinatm[39], 1819964927);
	TextDrawSetShadow(Devinatm[39], 0);
	TextDrawSetOutline(Devinatm[39], 0);
	TextDrawBackgroundColor(Devinatm[39], 255);
	TextDrawFont(Devinatm[39], 4);
	TextDrawSetProportional(Devinatm[39], 1);

	Devinatm[40] = TextDrawCreate(186.000, 289.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[40], 0.479, 1.120);
	TextDrawTextSize(Devinatm[40], 1.000, 15.000);
	TextDrawAlignment(Devinatm[40], 0);
	TextDrawColor(Devinatm[40], 1819964927);
	TextDrawSetShadow(Devinatm[40], 0);
	TextDrawSetOutline(Devinatm[40], 0);
	TextDrawBackgroundColor(Devinatm[40], 255);
	TextDrawFont(Devinatm[40], 4);
	TextDrawSetProportional(Devinatm[40], 1);

	Devinatm[41] = TextDrawCreate(186.000, 306.000, "LD_BUM:blkdot");
	TextDrawLetterSize(Devinatm[41], 0.479, 1.120);
	TextDrawTextSize(Devinatm[41], 7.000, -2.000);
	TextDrawAlignment(Devinatm[41], 0);
	TextDrawColor(Devinatm[41], 1819964927);
	TextDrawSetShadow(Devinatm[41], 0);
	TextDrawSetOutline(Devinatm[41], 0);
	TextDrawBackgroundColor(Devinatm[41], 255);
	TextDrawFont(Devinatm[41], 4);
	TextDrawSetProportional(Devinatm[41], 1);

	Devinatm[42] = TextDrawCreate(190.000, 287.000, ">");
	TextDrawLetterSize(Devinatm[42], 0.300, 1.899);
	TextDrawTextSize(Devinatm[42], 466.000, 12.000);
	TextDrawAlignment(Devinatm[42], 0);
	TextDrawColor(Devinatm[42], 1819964927);
	TextDrawSetShadow(Devinatm[42], 0);
	TextDrawSetOutline(Devinatm[42], 0);
	TextDrawBackgroundColor(Devinatm[42], 150);
	TextDrawFont(Devinatm[42], 1);
	TextDrawSetProportional(Devinatm[42], 1);

	Devinatm[43] = TextDrawCreate(199.000, 290.000, "Log Out");
	TextDrawLetterSize(Devinatm[43], 0.217, 1.297);
	TextDrawTextSize(Devinatm[43], 466.000, 12.000);
	TextDrawAlignment(Devinatm[43], 0);
	TextDrawColor(Devinatm[43], -1);
	TextDrawSetShadow(Devinatm[43], 0);
	TextDrawSetOutline(Devinatm[43], 0);
	TextDrawBackgroundColor(Devinatm[43], 150);
	TextDrawFont(Devinatm[43], 1);
	TextDrawSetProportional(Devinatm[43], 1);
	TextDrawSetSelectable(Devinatm[43], 1);

	KILLFLASHSETTING[0] = TextDrawCreate(340.000, 112.000, "LD_DUAL:white");
	TextDrawTextSize(KILLFLASHSETTING[0], 100.000, 27.000);
	TextDrawAlignment(KILLFLASHSETTING[0], 1);
	TextDrawColor(KILLFLASHSETTING[0], 657081855);
	TextDrawSetShadow(KILLFLASHSETTING[0], 0);
	TextDrawSetOutline(KILLFLASHSETTING[0], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[0], 255);
	TextDrawFont(KILLFLASHSETTING[0], 4);
	TextDrawSetProportional(KILLFLASHSETTING[0], 1);

	KILLFLASHSETTING[1] = TextDrawCreate(390.000, 118.000, "Killflash Menu");
	TextDrawLetterSize(KILLFLASHSETTING[1], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[1], 2);
	TextDrawColor(KILLFLASHSETTING[1], -1);
	TextDrawSetShadow(KILLFLASHSETTING[1], 1);
	TextDrawSetOutline(KILLFLASHSETTING[1], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[1], 150);
	TextDrawFont(KILLFLASHSETTING[1], 1);
	TextDrawSetProportional(KILLFLASHSETTING[1], 1);

	KILLFLASHSETTING[2] = TextDrawCreate(340.000, 145.000, "LD_DUAL:white");
	TextDrawTextSize(KILLFLASHSETTING[2], 132.000, 27.000);
	TextDrawAlignment(KILLFLASHSETTING[2], 1);
	TextDrawColor(KILLFLASHSETTING[2], 657081855);
	TextDrawSetShadow(KILLFLASHSETTING[2], 0);
	TextDrawSetOutline(KILLFLASHSETTING[2], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[2], 255);
	TextDrawFont(KILLFLASHSETTING[2], 4);
	TextDrawSetProportional(KILLFLASHSETTING[2], 1);
	TextDrawSetSelectable(KILLFLASHSETTING[2], 1);

	KILLFLASHSETTING[3] = TextDrawCreate(400.000, 181.000, "Killflash Kuning");
	TextDrawLetterSize(KILLFLASHSETTING[3], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[3], 2);
	TextDrawColor(KILLFLASHSETTING[3], -1);
	TextDrawSetShadow(KILLFLASHSETTING[3], 1);
	TextDrawSetOutline(KILLFLASHSETTING[3], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[3], 150);
	TextDrawFont(KILLFLASHSETTING[3], 1);
	TextDrawSetProportional(KILLFLASHSETTING[3], 1);

	KILLFLASHSETTING[4] = TextDrawCreate(340.000, 175.000, "LD_DUAL:white");
	TextDrawTextSize(KILLFLASHSETTING[4], 132.000, 27.000);
	TextDrawAlignment(KILLFLASHSETTING[4], 1);
	TextDrawColor(KILLFLASHSETTING[4], 657081855);
	TextDrawSetShadow(KILLFLASHSETTING[4], 0);
	TextDrawSetOutline(KILLFLASHSETTING[4], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[4], 255);
	TextDrawFont(KILLFLASHSETTING[4], 4);
	TextDrawSetProportional(KILLFLASHSETTING[4], 1);
	TextDrawSetSelectable(KILLFLASHSETTING[4], 1);

	KILLFLASHSETTING[5] = TextDrawCreate(395.000, 211.000, "Killflash Pink");
	TextDrawLetterSize(KILLFLASHSETTING[5], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[5], 2);
	TextDrawColor(KILLFLASHSETTING[5], -1);
	TextDrawSetShadow(KILLFLASHSETTING[5], 1);
	TextDrawSetOutline(KILLFLASHSETTING[5], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[5], 150);
	TextDrawFont(KILLFLASHSETTING[5], 1);
	TextDrawSetProportional(KILLFLASHSETTING[5], 1);

	KILLFLASHSETTING[6] = TextDrawCreate(340.000, 205.000, "LD_DUAL:white");
	TextDrawTextSize(KILLFLASHSETTING[6], 132.000, 27.000);
	TextDrawAlignment(KILLFLASHSETTING[6], 1);
	TextDrawColor(KILLFLASHSETTING[6], 657081855);
	TextDrawSetShadow(KILLFLASHSETTING[6], 0);
	TextDrawSetOutline(KILLFLASHSETTING[6], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[6], 255);
	TextDrawFont(KILLFLASHSETTING[6], 4);
	TextDrawSetProportional(KILLFLASHSETTING[6], 1);
	TextDrawSetSelectable(KILLFLASHSETTING[6], 1);

	KILLFLASHSETTING[7] = TextDrawCreate(394.000, 241.000, "Killflash Biru");
	TextDrawLetterSize(KILLFLASHSETTING[7], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[7], 2);
	TextDrawColor(KILLFLASHSETTING[7], -1);
	TextDrawSetShadow(KILLFLASHSETTING[7], 1);
	TextDrawSetOutline(KILLFLASHSETTING[7], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[7], 150);
	TextDrawFont(KILLFLASHSETTING[7], 1);
	TextDrawSetProportional(KILLFLASHSETTING[7], 1);

	KILLFLASHSETTING[8] = TextDrawCreate(340.000, 235.000, "LD_DUAL:white");
	TextDrawTextSize(KILLFLASHSETTING[8], 132.000, 27.000);
	TextDrawAlignment(KILLFLASHSETTING[8], 1);
	TextDrawColor(KILLFLASHSETTING[8], 657081855);
	TextDrawSetShadow(KILLFLASHSETTING[8], 0);
	TextDrawSetOutline(KILLFLASHSETTING[8], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[8], 255);
	TextDrawFont(KILLFLASHSETTING[8], 4);
	TextDrawSetProportional(KILLFLASHSETTING[8], 1);
	TextDrawSetSelectable(KILLFLASHSETTING[8], 1);

	KILLFLASHSETTING[9] = TextDrawCreate(396.000, 151.000, "Killflash Ungu");
	TextDrawLetterSize(KILLFLASHSETTING[9], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[9], 2);
	TextDrawColor(KILLFLASHSETTING[9], -1);
	TextDrawSetShadow(KILLFLASHSETTING[9], 1);
	TextDrawSetOutline(KILLFLASHSETTING[9], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[9], 150);
	TextDrawFont(KILLFLASHSETTING[9], 1);
	TextDrawSetProportional(KILLFLASHSETTING[9], 1);

	KILLFLASHSETTING[10] = TextDrawCreate(340.000, 265.000, "LD_DUAL:white");
	TextDrawTextSize(KILLFLASHSETTING[10], 132.000, 27.000);
	TextDrawAlignment(KILLFLASHSETTING[10], 1);
	TextDrawColor(KILLFLASHSETTING[10], 657081855);
	TextDrawSetShadow(KILLFLASHSETTING[10], 0);
	TextDrawSetOutline(KILLFLASHSETTING[10], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[10], 255);
	TextDrawFont(KILLFLASHSETTING[10], 4);
	TextDrawSetProportional(KILLFLASHSETTING[10], 1);
	TextDrawSetSelectable(KILLFLASHSETTING[10], 1);

	KILLFLASHSETTING[11] = TextDrawCreate(399.000, 271.000, "Killflash Merah");
	TextDrawLetterSize(KILLFLASHSETTING[11], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[11], 2);
	TextDrawColor(KILLFLASHSETTING[11], -1);
	TextDrawSetShadow(KILLFLASHSETTING[11], 1);
	TextDrawSetOutline(KILLFLASHSETTING[11], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[11], 150);
	TextDrawFont(KILLFLASHSETTING[11], 1);
	TextDrawSetProportional(KILLFLASHSETTING[11], 1);

	KILLFLASHSETTING[12] = TextDrawCreate(442.000, 112.000, "LD_DUAL:white");
	TextDrawTextSize(KILLFLASHSETTING[12], 30.000, 27.000);
	TextDrawAlignment(KILLFLASHSETTING[12], 1);
	TextDrawColor(KILLFLASHSETTING[12], 657081855);
	TextDrawSetShadow(KILLFLASHSETTING[12], 0);
	TextDrawSetOutline(KILLFLASHSETTING[12], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[12], 255);
	TextDrawFont(KILLFLASHSETTING[12], 4);
	TextDrawSetProportional(KILLFLASHSETTING[12], 1);
	TextDrawSetSelectable(KILLFLASHSETTING[12], 1);

	KILLFLASHSETTING[13] = TextDrawCreate(457.000, 118.000, "X");
	TextDrawLetterSize(KILLFLASHSETTING[13], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[13], 2);
	TextDrawColor(KILLFLASHSETTING[13], -1);
	TextDrawSetShadow(KILLFLASHSETTING[13], 1);
	TextDrawSetOutline(KILLFLASHSETTING[13], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[13], 150);
	TextDrawFont(KILLFLASHSETTING[13], 1);
	TextDrawSetProportional(KILLFLASHSETTING[13], 1);

	KILLFLASHSETTING[14] = TextDrawCreate(458.000, 151.000, ">");
	TextDrawLetterSize(KILLFLASHSETTING[14], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[14], 2);
	TextDrawColor(KILLFLASHSETTING[14], -1);
	TextDrawSetShadow(KILLFLASHSETTING[14], 1);
	TextDrawSetOutline(KILLFLASHSETTING[14], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[14], 150);
	TextDrawFont(KILLFLASHSETTING[14], 1);
	TextDrawSetProportional(KILLFLASHSETTING[14], 1);

	KILLFLASHSETTING[15] = TextDrawCreate(458.000, 182.000, ">");
	TextDrawLetterSize(KILLFLASHSETTING[15], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[15], 2);
	TextDrawColor(KILLFLASHSETTING[15], -1);
	TextDrawSetShadow(KILLFLASHSETTING[15], 1);
	TextDrawSetOutline(KILLFLASHSETTING[15], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[15], 150);
	TextDrawFont(KILLFLASHSETTING[15], 1);
	TextDrawSetProportional(KILLFLASHSETTING[15], 1);

	KILLFLASHSETTING[16] = TextDrawCreate(458.000, 211.000, ">");
	TextDrawLetterSize(KILLFLASHSETTING[16], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[16], 2);
	TextDrawColor(KILLFLASHSETTING[16], -1);
	TextDrawSetShadow(KILLFLASHSETTING[16], 1);
	TextDrawSetOutline(KILLFLASHSETTING[16], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[16], 150);
	TextDrawFont(KILLFLASHSETTING[16], 1);
	TextDrawSetProportional(KILLFLASHSETTING[16], 1);

	KILLFLASHSETTING[17] = TextDrawCreate(458.000, 242.000, ">");
	TextDrawLetterSize(KILLFLASHSETTING[17], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[17], 2);
	TextDrawColor(KILLFLASHSETTING[17], -1);
	TextDrawSetShadow(KILLFLASHSETTING[17], 1);
	TextDrawSetOutline(KILLFLASHSETTING[17], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[17], 150);
	TextDrawFont(KILLFLASHSETTING[17], 1);
	TextDrawSetProportional(KILLFLASHSETTING[17], 1);

	KILLFLASHSETTING[18] = TextDrawCreate(458.000, 271.000, ">");
	TextDrawLetterSize(KILLFLASHSETTING[18], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[18], 2);
	TextDrawColor(KILLFLASHSETTING[18], -1);
	TextDrawSetShadow(KILLFLASHSETTING[18], 1);
	TextDrawSetOutline(KILLFLASHSETTING[18], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[18], 150);
	TextDrawFont(KILLFLASHSETTING[18], 1);
	TextDrawSetProportional(KILLFLASHSETTING[18], 1);

	KILLFLASHSETTING[19] = TextDrawCreate(353.000, 271.000, "-]");
	TextDrawLetterSize(KILLFLASHSETTING[19], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[19], 2);
	TextDrawColor(KILLFLASHSETTING[19], -1);
	TextDrawSetShadow(KILLFLASHSETTING[19], 1);
	TextDrawSetOutline(KILLFLASHSETTING[19], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[19], 150);
	TextDrawFont(KILLFLASHSETTING[19], 1);
	TextDrawSetProportional(KILLFLASHSETTING[19], 1);

	KILLFLASHSETTING[20] = TextDrawCreate(353.000, 241.000, "-]");
	TextDrawLetterSize(KILLFLASHSETTING[20], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[20], 2);
	TextDrawColor(KILLFLASHSETTING[20], -1);
	TextDrawSetShadow(KILLFLASHSETTING[20], 1);
	TextDrawSetOutline(KILLFLASHSETTING[20], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[20], 150);
	TextDrawFont(KILLFLASHSETTING[20], 1);
	TextDrawSetProportional(KILLFLASHSETTING[20], 1);

	KILLFLASHSETTING[21] = TextDrawCreate(353.000, 210.000, "-]");
	TextDrawLetterSize(KILLFLASHSETTING[21], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[21], 2);
	TextDrawColor(KILLFLASHSETTING[21], -1);
	TextDrawSetShadow(KILLFLASHSETTING[21], 1);
	TextDrawSetOutline(KILLFLASHSETTING[21], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[21], 150);
	TextDrawFont(KILLFLASHSETTING[21], 1);
	TextDrawSetProportional(KILLFLASHSETTING[21], 1);

	KILLFLASHSETTING[22] = TextDrawCreate(353.000, 181.000, "-]");
	TextDrawLetterSize(KILLFLASHSETTING[22], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[22], 2);
	TextDrawColor(KILLFLASHSETTING[22], -1);
	TextDrawSetShadow(KILLFLASHSETTING[22], 1);
	TextDrawSetOutline(KILLFLASHSETTING[22], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[22], 150);
	TextDrawFont(KILLFLASHSETTING[22], 1);
	TextDrawSetProportional(KILLFLASHSETTING[22], 1);

	KILLFLASHSETTING[23] = TextDrawCreate(353.000, 151.000, "-]");
	TextDrawLetterSize(KILLFLASHSETTING[23], 0.300, 1.500);
	TextDrawAlignment(KILLFLASHSETTING[23], 2);
	TextDrawColor(KILLFLASHSETTING[23], -1);
	TextDrawSetShadow(KILLFLASHSETTING[23], 1);
	TextDrawSetOutline(KILLFLASHSETTING[23], 0);
	TextDrawBackgroundColor(KILLFLASHSETTING[23], 150);
	TextDrawFont(KILLFLASHSETTING[23], 1);
	TextDrawSetProportional(KILLFLASHSETTING[23], 1);
}

stock CreateAllPTextdraw(playerid)
{
	
	SERVERHBETD[playerid][0] = CreatePlayerTextDraw(playerid, 53.000000, 418.000000, "76");
	PlayerTextDrawFont(playerid, SERVERHBETD[playerid][0], 1);
	PlayerTextDrawLetterSize(playerid, SERVERHBETD[playerid][0], 0.158333, 0.800000);
	PlayerTextDrawTextSize(playerid, SERVERHBETD[playerid][0], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SERVERHBETD[playerid][0], 0);
	PlayerTextDrawSetShadow(playerid, SERVERHBETD[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, SERVERHBETD[playerid][0], 2);
	PlayerTextDrawColor(playerid, SERVERHBETD[playerid][0], -1);
	PlayerTextDrawBackgroundColor(playerid, SERVERHBETD[playerid][0], 255);
	PlayerTextDrawBoxColor(playerid, SERVERHBETD[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, SERVERHBETD[playerid][0], 0);
	PlayerTextDrawSetProportional(playerid, SERVERHBETD[playerid][0], 1);
	PlayerTextDrawSetSelectable(playerid, SERVERHBETD[playerid][0], 0);

	SERVERHBETD[playerid][1] = CreatePlayerTextDraw(playerid, 71.000000, 418.000000, "79");
	PlayerTextDrawFont(playerid, SERVERHBETD[playerid][1], 1);
	PlayerTextDrawLetterSize(playerid, SERVERHBETD[playerid][1], 0.158333, 0.800000);
	PlayerTextDrawTextSize(playerid, SERVERHBETD[playerid][1], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SERVERHBETD[playerid][1], 0);
	PlayerTextDrawSetShadow(playerid, SERVERHBETD[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, SERVERHBETD[playerid][1], 2);
	PlayerTextDrawColor(playerid, SERVERHBETD[playerid][1], -1);
	PlayerTextDrawBackgroundColor(playerid, SERVERHBETD[playerid][1], 255);
	PlayerTextDrawBoxColor(playerid, SERVERHBETD[playerid][1], 50);
	PlayerTextDrawUseBox(playerid, SERVERHBETD[playerid][1], 0);
	PlayerTextDrawSetProportional(playerid, SERVERHBETD[playerid][1], 1);
	PlayerTextDrawSetSelectable(playerid, SERVERHBETD[playerid][1], 0);

	SERVERHBETD[playerid][2] = CreatePlayerTextDraw(playerid, 90.000000, 418.000000, "79");
	PlayerTextDrawFont(playerid, SERVERHBETD[playerid][2], 1);
	PlayerTextDrawLetterSize(playerid, SERVERHBETD[playerid][2], 0.158333, 0.800000);
	PlayerTextDrawTextSize(playerid, SERVERHBETD[playerid][2], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SERVERHBETD[playerid][2], 0);
	PlayerTextDrawSetShadow(playerid, SERVERHBETD[playerid][2], 0);
	PlayerTextDrawAlignment(playerid, SERVERHBETD[playerid][2], 2);
	PlayerTextDrawColor(playerid, SERVERHBETD[playerid][2], -1);
	PlayerTextDrawBackgroundColor(playerid, SERVERHBETD[playerid][2], 255);
	PlayerTextDrawBoxColor(playerid, SERVERHBETD[playerid][2], 50);
	PlayerTextDrawUseBox(playerid, SERVERHBETD[playerid][2], 0);
	PlayerTextDrawSetProportional(playerid, SERVERHBETD[playerid][2], 1);
	PlayerTextDrawSetSelectable(playerid, SERVERHBETD[playerid][2], 0);

	SERVERHBETD[playerid][3] = CreatePlayerTextDraw(playerid, 109.000000, 418.000000, "18");
	PlayerTextDrawFont(playerid, SERVERHBETD[playerid][3], 1);
	PlayerTextDrawLetterSize(playerid, SERVERHBETD[playerid][3], 0.158333, 0.800000);
	PlayerTextDrawTextSize(playerid, SERVERHBETD[playerid][3], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SERVERHBETD[playerid][3], 0);
	PlayerTextDrawSetShadow(playerid, SERVERHBETD[playerid][3], 0);
	PlayerTextDrawAlignment(playerid, SERVERHBETD[playerid][3], 2);
	PlayerTextDrawColor(playerid, SERVERHBETD[playerid][3], -1);
	PlayerTextDrawBackgroundColor(playerid, SERVERHBETD[playerid][3], 255);
	PlayerTextDrawBoxColor(playerid, SERVERHBETD[playerid][3], 50);
	PlayerTextDrawUseBox(playerid, SERVERHBETD[playerid][3], 0);
	PlayerTextDrawSetProportional(playerid, SERVERHBETD[playerid][3], 1);
	PlayerTextDrawSetSelectable(playerid, SERVERHBETD[playerid][3], 0);

	SERVERHBETD[playerid][4] = CreatePlayerTextDraw(playerid, 128.000000, 418.000000, "25");
	PlayerTextDrawFont(playerid, SERVERHBETD[playerid][4], 1);
	PlayerTextDrawLetterSize(playerid, SERVERHBETD[playerid][4], 0.158333, 0.800000);
	PlayerTextDrawTextSize(playerid, SERVERHBETD[playerid][4], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SERVERHBETD[playerid][4], 0);
	PlayerTextDrawSetShadow(playerid, SERVERHBETD[playerid][4], 0);
	PlayerTextDrawAlignment(playerid, SERVERHBETD[playerid][4], 2);
	PlayerTextDrawColor(playerid, SERVERHBETD[playerid][4], -1);
	PlayerTextDrawBackgroundColor(playerid, SERVERHBETD[playerid][4], 255);
	PlayerTextDrawBoxColor(playerid, SERVERHBETD[playerid][4], 50);
	PlayerTextDrawUseBox(playerid, SERVERHBETD[playerid][4], 0);
	PlayerTextDrawSetProportional(playerid, SERVERHBETD[playerid][4], 1);
	PlayerTextDrawSetSelectable(playerid, SERVERHBETD[playerid][4], 0);

	SERVERHBETD[playerid][5] = CreatePlayerTextDraw(playerid, 159.000000, 372.500000, "ld_dual:white");
	PlayerTextDrawFont(playerid, SERVERHBETD[playerid][5], 4);
	PlayerTextDrawLetterSize(playerid, SERVERHBETD[playerid][5], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, SERVERHBETD[playerid][5], 38.500000, 6.500000);
	PlayerTextDrawSetOutline(playerid, SERVERHBETD[playerid][5], 1);
	PlayerTextDrawSetShadow(playerid, SERVERHBETD[playerid][5], 0);
	PlayerTextDrawAlignment(playerid, SERVERHBETD[playerid][5], 1);
	PlayerTextDrawColor(playerid, SERVERHBETD[playerid][5], -1);
	PlayerTextDrawBackgroundColor(playerid, SERVERHBETD[playerid][5], 255);
	PlayerTextDrawBoxColor(playerid, SERVERHBETD[playerid][5], 50);
	PlayerTextDrawUseBox(playerid, SERVERHBETD[playerid][5], 1);
	PlayerTextDrawSetProportional(playerid, SERVERHBETD[playerid][5], 1);
	PlayerTextDrawSetSelectable(playerid, SERVERHBETD[playerid][5], 0);

	SERVERHBETD[playerid][6] = CreatePlayerTextDraw(playerid, 176.000000, 389.000000, "93");
	PlayerTextDrawFont(playerid, SERVERHBETD[playerid][6], 1);
	PlayerTextDrawLetterSize(playerid, SERVERHBETD[playerid][6], 0.245829, 0.899999);
	PlayerTextDrawTextSize(playerid, SERVERHBETD[playerid][6], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SERVERHBETD[playerid][6], 0);
	PlayerTextDrawSetShadow(playerid, SERVERHBETD[playerid][6], 0);
	PlayerTextDrawAlignment(playerid, SERVERHBETD[playerid][6], 2);
	PlayerTextDrawColor(playerid, SERVERHBETD[playerid][6], 1549495551);
	PlayerTextDrawBackgroundColor(playerid, SERVERHBETD[playerid][6], 255);
	PlayerTextDrawBoxColor(playerid, SERVERHBETD[playerid][6], 50);
	PlayerTextDrawUseBox(playerid, SERVERHBETD[playerid][6], 0);
	PlayerTextDrawSetProportional(playerid, SERVERHBETD[playerid][6], 1);
	PlayerTextDrawSetSelectable(playerid, SERVERHBETD[playerid][6], 0);

	//SpawnStreetHome
	SpawnStreetHome[playerid][0] = CreatePlayerTextDraw(playerid, 262.000, 155.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpawnStreetHome[playerid][0], 113.000, 22.000);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][0], 1);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][0], 13055);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][0], 255);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][0], 4);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][0], 1);
    PlayerTextDrawSetSelectable(playerid, SpawnStreetHome[playerid][0], 1);

    SpawnStreetHome[playerid][1] = CreatePlayerTextDraw(playerid, 262.000, 177.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpawnStreetHome[playerid][1], 113.000, 22.000);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][1], 1);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][1], 13055);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][1], 255);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][1], 4);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][1], 1);
    PlayerTextDrawSetSelectable(playerid, SpawnStreetHome[playerid][1], 1);

    SpawnStreetHome[playerid][2] = CreatePlayerTextDraw(playerid, 262.000, 199.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpawnStreetHome[playerid][2], 113.000, 22.000);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][2], 1);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][2], 13055);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][2], 255);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][2], 4);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][2], 1);
    PlayerTextDrawSetSelectable(playerid, SpawnStreetHome[playerid][2], 1);

    SpawnStreetHome[playerid][3] = CreatePlayerTextDraw(playerid, 262.000, 221.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpawnStreetHome[playerid][3], 113.000, 22.000);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][3], 1);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][3], 13055);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][3], 255);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][3], 4);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][3], 1);
    PlayerTextDrawSetSelectable(playerid, SpawnStreetHome[playerid][3], 1);

    SpawnStreetHome[playerid][4] = CreatePlayerTextDraw(playerid, 262.000, 242.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpawnStreetHome[playerid][4], 113.000, 22.000);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][4], 1);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][4], 512819199);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][4], 255);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][4], 4);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][4], 1);
    PlayerTextDrawSetSelectable(playerid, SpawnStreetHome[playerid][4], 1);

    SpawnStreetHome[playerid][5] = CreatePlayerTextDraw(playerid, 317.000, 161.000, "Bandara");
    PlayerTextDrawLetterSize(playerid, SpawnStreetHome[playerid][5], 0.179, 0.998);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][5], 2);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][5], 512819199);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][5], 150);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][5], 1);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][5], 1);

    SpawnStreetHome[playerid][6] = CreatePlayerTextDraw(playerid, 318.000, 182.000, "Carnaval");
    PlayerTextDrawLetterSize(playerid, SpawnStreetHome[playerid][6], 0.179, 0.998);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][6], 2);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][6], 512819199);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][6], 150);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][6], 1);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][6], 1);

    SpawnStreetHome[playerid][7] = CreatePlayerTextDraw(playerid, 262.000, 199.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpawnStreetHome[playerid][7], 41.000, 1.000);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][7], 1);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][7], -1);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][7], 255);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][7], 4);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][7], 1);
    PlayerTextDrawSetSelectable(playerid, SpawnStreetHome[playerid][7], 1);

    SpawnStreetHome[playerid][8] = CreatePlayerTextDraw(playerid, 318.000, 197.000, "property");
    PlayerTextDrawLetterSize(playerid, SpawnStreetHome[playerid][8], 0.109, 0.699);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][8], 2);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][8], -1);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][8], 150);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][8], 2);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][8], 1);

    SpawnStreetHome[playerid][9] = CreatePlayerTextDraw(playerid, 333.000, 199.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpawnStreetHome[playerid][9], 42.000, 1.000);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][9], 1);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][9], -1);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][9], 255);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][9], 4);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][9], 1);
    PlayerTextDrawSetSelectable(playerid, SpawnStreetHome[playerid][9], 1);

    SpawnStreetHome[playerid][10] = CreatePlayerTextDraw(playerid, 318.000, 207.000, "Rumah Pribadi");
    PlayerTextDrawLetterSize(playerid, SpawnStreetHome[playerid][10], 0.179, 0.998);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][10], 2);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][10], 512819199);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][10], 150);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][10], 1);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][10], 1);

    SpawnStreetHome[playerid][11] = CreatePlayerTextDraw(playerid, 318.000, 225.000, "Apartement");
    PlayerTextDrawLetterSize(playerid, SpawnStreetHome[playerid][11], 0.179, 0.998);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][11], 2);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][11], 512819199);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][11], 150);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][11], 1);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][11], 1);

    SpawnStreetHome[playerid][12] = CreatePlayerTextDraw(playerid, 321.000, 248.000, "Lokasi Terakhir");
    PlayerTextDrawLetterSize(playerid, SpawnStreetHome[playerid][12], 0.179, 0.998);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][12], 2);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][12], -1);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][12], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][12], 150);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][12], 1);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][12], 1);

    SpawnStreetHome[playerid][13] = CreatePlayerTextDraw(playerid, 310.000, 137.000, "PILIH LOKASI SPAWN");
    PlayerTextDrawLetterSize(playerid, SpawnStreetHome[playerid][13], 0.309, 1.699);
    PlayerTextDrawAlignment(playerid, SpawnStreetHome[playerid][13], 2);
    PlayerTextDrawColor(playerid, SpawnStreetHome[playerid][13], 512819199);
    PlayerTextDrawSetShadow(playerid, SpawnStreetHome[playerid][13], 0);
    PlayerTextDrawSetOutline(playerid, SpawnStreetHome[playerid][13], 0);
    PlayerTextDrawBackgroundColor(playerid, SpawnStreetHome[playerid][13], 150);
    PlayerTextDrawFont(playerid, SpawnStreetHome[playerid][13], 3);
    PlayerTextDrawSetProportional(playerid, SpawnStreetHome[playerid][13], 1);

	//nameserver
	StreetHomeRoleplay[playerid][0] = CreatePlayerTextDraw(playerid, 297.000, 1.000, "D");
    PlayerTextDrawLetterSize(playerid, StreetHomeRoleplay[playerid][0], 0.729, 4.899);
    PlayerTextDrawAlignment(playerid, StreetHomeRoleplay[playerid][0], 1);
    PlayerTextDrawColor(playerid, StreetHomeRoleplay[playerid][0], 12582911);
    PlayerTextDrawSetShadow(playerid, StreetHomeRoleplay[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, StreetHomeRoleplay[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, StreetHomeRoleplay[playerid][0], 150);
    PlayerTextDrawFont(playerid, StreetHomeRoleplay[playerid][0], 2);
    PlayerTextDrawSetProportional(playerid, StreetHomeRoleplay[playerid][0], 1);

    StreetHomeRoleplay[playerid][1] = CreatePlayerTextDraw(playerid, 304.000, 16.000, "D");
    PlayerTextDrawLetterSize(playerid, StreetHomeRoleplay[playerid][1], 0.230, 1.899);
    PlayerTextDrawAlignment(playerid, StreetHomeRoleplay[playerid][1], 1);
    PlayerTextDrawColor(playerid, StreetHomeRoleplay[playerid][1], 12582911);
    PlayerTextDrawSetShadow(playerid, StreetHomeRoleplay[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, StreetHomeRoleplay[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, StreetHomeRoleplay[playerid][1], 150);
    PlayerTextDrawFont(playerid, StreetHomeRoleplay[playerid][1], 2);
    PlayerTextDrawSetProportional(playerid, StreetHomeRoleplay[playerid][1], 1);

    StreetHomeRoleplay[playerid][2] = CreatePlayerTextDraw(playerid, 304.000, 20.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, StreetHomeRoleplay[playerid][2], 6.000, 11.000);
    PlayerTextDrawAlignment(playerid, StreetHomeRoleplay[playerid][2], 1);
    PlayerTextDrawColor(playerid, StreetHomeRoleplay[playerid][2], 12582911);
    PlayerTextDrawSetShadow(playerid, StreetHomeRoleplay[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, StreetHomeRoleplay[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, StreetHomeRoleplay[playerid][2], 255);
    PlayerTextDrawFont(playerid, StreetHomeRoleplay[playerid][2], 4);
    PlayerTextDrawSetProportional(playerid, StreetHomeRoleplay[playerid][2], 1);

    StreetHomeRoleplay[playerid][3] = CreatePlayerTextDraw(playerid, 318.000, 20.000, "UNIA");
    PlayerTextDrawLetterSize(playerid, StreetHomeRoleplay[playerid][3], 0.170, 0.999);
    PlayerTextDrawAlignment(playerid, StreetHomeRoleplay[playerid][3], 1);
    PlayerTextDrawColor(playerid, StreetHomeRoleplay[playerid][3], -1);
    PlayerTextDrawSetShadow(playerid, StreetHomeRoleplay[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, StreetHomeRoleplay[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, StreetHomeRoleplay[playerid][3], 150);
    PlayerTextDrawFont(playerid, StreetHomeRoleplay[playerid][3], 2);
    PlayerTextDrawSetProportional(playerid, StreetHomeRoleplay[playerid][3], 1);

    StreetHomeRoleplay[playerid][4] = CreatePlayerTextDraw(playerid, 318.000, 28.000, "Roleplay");
    PlayerTextDrawLetterSize(playerid, StreetHomeRoleplay[playerid][4], 0.160, 0.899);
    PlayerTextDrawAlignment(playerid, StreetHomeRoleplay[playerid][4], 1);
    PlayerTextDrawColor(playerid, StreetHomeRoleplay[playerid][4], -1);
    PlayerTextDrawSetShadow(playerid, StreetHomeRoleplay[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, StreetHomeRoleplay[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, StreetHomeRoleplay[playerid][4], 150);
    PlayerTextDrawFont(playerid, StreetHomeRoleplay[playerid][4], 1);
    PlayerTextDrawSetProportional(playerid, StreetHomeRoleplay[playerid][4], 1);
	
	//tdtoll
	PlayerTollTD[playerid][0] = CreatePlayerTextDraw(playerid, 371.000, 132.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][0], 134.000, 236.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][0], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][0], 8421631);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][0], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][0], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][0], 1);

    PlayerTollTD[playerid][1] = CreatePlayerTextDraw(playerid, 373.000, 135.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][1], 130.000, 230.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][1], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][1], 421097727);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][1], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][1], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][1], 1);

    PlayerTollTD[playerid][2] = CreatePlayerTextDraw(playerid, 438.000, 135.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][2], 65.000, 94.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][2], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][2], 12582911);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][2], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][2], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][2], 1);

    PlayerTollTD[playerid][3] = CreatePlayerTextDraw(playerid, 393.000, 159.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][3], 90.000, 44.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][3], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][3], 8421631);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][3], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][3], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][3], 1);

    PlayerTollTD[playerid][4] = CreatePlayerTextDraw(playerid, 468.000, 288.000, "TAP");
    PlayerTextDrawLetterSize(playerid, PlayerTollTD[playerid][4], 0.260, 1.099);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][4], 2);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][4], 512819199);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][4], 1);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][4], 150);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][4], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][4], 1);

    PlayerTollTD[playerid][5] = CreatePlayerTextDraw(playerid, 437.000, 175.000, "StreetHome");
    PlayerTextDrawLetterSize(playerid, PlayerTollTD[playerid][5], 0.509, 2.199);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][5], 2);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][5], -7601921);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][5], 1);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][5], 150);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][5], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][5], 1);

    PlayerTollTD[playerid][6] = CreatePlayerTextDraw(playerid, 437.000, 175.000, "StreetHome");
    PlayerTextDrawLetterSize(playerid, PlayerTollTD[playerid][6], 0.509, 2.199);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][6], 2);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][6], -7601921);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][6], 1);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][6], 150);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][6], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][6], 1);

    PlayerTollTD[playerid][7] = CreatePlayerTextDraw(playerid, 437.000, 165.000, "GERBANG TOLL");
    PlayerTextDrawLetterSize(playerid, PlayerTollTD[playerid][7], 0.260, 1.299);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][7], 2);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][7], -7601921);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][7], 1);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][7], 150);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][7], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][7], 1);

    PlayerTollTD[playerid][8] = CreatePlayerTextDraw(playerid, 376.000, 138.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][8], 4.000, 224.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][8], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][8], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][8], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][8], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][8], 1);

    PlayerTollTD[playerid][9] = CreatePlayerTextDraw(playerid, 376.000, 138.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][9], 124.000, 4.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][9], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][9], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][9], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][9], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][9], 1);

    PlayerTollTD[playerid][10] = CreatePlayerTextDraw(playerid, 496.000, 141.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][10], 4.000, 221.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][10], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][10], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][10], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][10], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][10], 1);

    PlayerTollTD[playerid][11] = CreatePlayerTextDraw(playerid, 376.000, 358.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][11], 124.000, 4.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][11], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][11], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][11], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][11], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][11], 1);

    PlayerTollTD[playerid][12] = CreatePlayerTextDraw(playerid, 376.000, 237.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][12], 63.000, 125.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][12], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][12], 512819199);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][12], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][12], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][12], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][12], 1);

    PlayerTollTD[playerid][13] = CreatePlayerTextDraw(playerid, 442.000, 237.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][13], 51.000, 82.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][13], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][13], 512819199);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][13], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][13], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][13], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][13], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][13], 1);

    PlayerTollTD[playerid][14] = CreatePlayerTextDraw(playerid, 442.000, 319.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][14], 51.000, 3.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][14], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][14], -65281);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][14], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][14], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][14], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][14], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][14], 1);

    PlayerTollTD[playerid][15] = CreatePlayerTextDraw(playerid, 384.000, 261.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][15], 47.000, 49.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][15], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][15], 421097727);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][15], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][15], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][15], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][15], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][15], 1);

    PlayerTollTD[playerid][16] = CreatePlayerTextDraw(playerid, 394.000, 277.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][16], 29.000, 6.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][16], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][16], 255);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][16], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][16], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][16], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][16], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][16], 1);

    PlayerTollTD[playerid][17] = CreatePlayerTextDraw(playerid, 397.000, 280.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][17], 23.000, 7.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][17], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][17], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][17], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][17], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][17], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][17], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][17], 1);

    PlayerTollTD[playerid][18] = CreatePlayerTextDraw(playerid, 398.000, 281.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][18], 21.000, 0.500);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][18], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][18], 255);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][18], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][18], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][18], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][18], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][18], 1);

    PlayerTollTD[playerid][19] = CreatePlayerTextDraw(playerid, 446.000, 243.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][19], 44.000, 26.500);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][19], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][19], 255);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][19], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][19], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][19], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][19], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][19], 1);

    PlayerTollTD[playerid][20] = CreatePlayerTextDraw(playerid, 447.000, 245.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][20], 41.000, 22.500);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][20], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][20], 1433087999);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][20], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][20], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][20], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][20], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][20], 1);

    PlayerTollTD[playerid][21] = CreatePlayerTextDraw(playerid, 446.000, 267.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][21], 44.000, 53.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][21], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][21], 255);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][21], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][21], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][21], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][21], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][21], 1);

    PlayerTollTD[playerid][22] = CreatePlayerTextDraw(playerid, 447.000, 268.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][22], 42.000, 51.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][22], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][22], 512819199);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][22], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][22], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][22], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][22], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][22], 1);

    PlayerTollTD[playerid][23] = CreatePlayerTextDraw(playerid, 450.000, 272.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, PlayerTollTD[playerid][23], 36.000, 43.000);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][23], 1);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][23], 255);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][23], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][23], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][23], 255);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][23], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][23], 1);
    PlayerTextDrawSetSelectable(playerid, PlayerTollTD[playerid][23], 1);

    PlayerTollTD[playerid][24] = CreatePlayerTextDraw(playerid, 468.000, 288.000, "TAP");
    PlayerTextDrawLetterSize(playerid, PlayerTollTD[playerid][24], 0.260, 1.099);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][24], 2);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][24], 512819199);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][24], 1);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][24], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][24], 150);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][24], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][24], 1);

    PlayerTollTD[playerid][25] = CreatePlayerTextDraw(playerid, 407.000, 248.000, "Tanda terima");
    PlayerTextDrawLetterSize(playerid, PlayerTollTD[playerid][25], 0.180, 1.099);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][25], 2);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][25], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][25], 1);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][25], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][25], 150);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][25], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][25], 1);

    PlayerTollTD[playerid][26] = CreatePlayerTextDraw(playerid, 407.000, 248.000, "Tanda terima");
    PlayerTextDrawLetterSize(playerid, PlayerTollTD[playerid][26], 0.180, 1.099);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][26], 2);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][26], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][26], 1);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][26], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][26], 150);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][26], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][26], 1);

    PlayerTollTD[playerid][27] = CreatePlayerTextDraw(playerid, 407.000, 248.000, "Tanda terima");
    PlayerTextDrawLetterSize(playerid, PlayerTollTD[playerid][27], 0.180, 1.099);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][27], 2);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][27], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][27], 1);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][27], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][27], 150);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][27], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][27], 1);

    PlayerTollTD[playerid][28] = CreatePlayerTextDraw(playerid, 467.000, 251.000, "$900");
    PlayerTextDrawLetterSize(playerid, PlayerTollTD[playerid][28], 0.180, 1.099);
    PlayerTextDrawAlignment(playerid, PlayerTollTD[playerid][28], 2);
    PlayerTextDrawColor(playerid, PlayerTollTD[playerid][28], 2096890111);
    PlayerTextDrawSetShadow(playerid, PlayerTollTD[playerid][28], 1);
    PlayerTextDrawSetOutline(playerid, PlayerTollTD[playerid][28], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTollTD[playerid][28], 150);
    PlayerTextDrawFont(playerid, PlayerTollTD[playerid][28], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTollTD[playerid][28], 1);

	//loginStreetHome
    LoginStreetHome[playerid][0] = CreatePlayerTextDraw(playerid, 99.000, 130.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][0], 186.000, 161.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][0], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][0], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][0], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][0], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][0], 1);

    LoginStreetHome[playerid][1] = CreatePlayerTextDraw(playerid, 254.000, 111.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][1], 38.000, 41.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][1], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][1], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][1], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][1], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][1], 1);

    LoginStreetHome[playerid][2] = CreatePlayerTextDraw(playerid, 93.000, 111.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][2], 38.000, 41.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][2], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][2], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][2], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][2], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][2], 1);

    LoginStreetHome[playerid][3] = CreatePlayerTextDraw(playerid, 93.000, 269.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][3], 38.000, 41.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][3], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][3], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][3], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][3], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][3], 1);

    LoginStreetHome[playerid][4] = CreatePlayerTextDraw(playerid, 254.000, 269.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][4], 38.000, 41.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][4], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][4], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][4], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][4], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][4], 1);

    LoginStreetHome[playerid][5] = CreatePlayerTextDraw(playerid, 111.000, 118.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][5], 162.000, 185.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][5], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][5], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][5], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][5], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][5], 1);

    LoginStreetHome[playerid][6] = CreatePlayerTextDraw(playerid, 297.000, 118.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][6], 287.000, 27.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][6], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][6], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][6], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][6], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][6], 1);

    LoginStreetHome[playerid][7] = CreatePlayerTextDraw(playerid, 294.000, 136.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][7], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][7], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][7], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][7], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][7], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][7], 1);

    LoginStreetHome[playerid][8] = CreatePlayerTextDraw(playerid, 294.000, 110.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][8], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][8], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][8], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][8], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][8], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][8], 1);

    LoginStreetHome[playerid][9] = CreatePlayerTextDraw(playerid, 571.000, 110.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][9], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][9], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][9], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][9], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][9], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][9], 1);

    LoginStreetHome[playerid][10] = CreatePlayerTextDraw(playerid, 571.000, 136.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][10], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][10], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][10], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][10], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][10], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][10], 1);

    LoginStreetHome[playerid][11] = CreatePlayerTextDraw(playerid, 303.000, 113.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][11], 277.000, 37.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][11], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][11], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][11], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][11], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][11], 1);

    LoginStreetHome[playerid][12] = CreatePlayerTextDraw(playerid, 297.000, 161.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][12], 144.000, 91.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][12], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][12], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][12], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][12], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][12], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][12], 1);

    LoginStreetHome[playerid][13] = CreatePlayerTextDraw(playerid, 294.000, 153.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][13], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][13], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][13], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][13], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][13], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][13], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][13], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][13], 1);

    LoginStreetHome[playerid][14] = CreatePlayerTextDraw(playerid, 428.000, 153.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][14], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][14], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][14], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][14], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][14], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][14], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][14], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][14], 1);

    LoginStreetHome[playerid][15] = CreatePlayerTextDraw(playerid, 428.000, 242.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][15], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][15], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][15], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][15], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][15], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][15], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][15], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][15], 1);

    LoginStreetHome[playerid][16] = CreatePlayerTextDraw(playerid, 294.000, 242.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][16], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][16], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][16], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][16], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][16], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][16], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][16], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][16], 1);

    LoginStreetHome[playerid][17] = CreatePlayerTextDraw(playerid, 304.000, 156.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][17], 132.000, 100.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][17], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][17], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][17], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][17], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][17], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][17], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][17], 1);

    LoginStreetHome[playerid][18] = CreatePlayerTextDraw(playerid, 297.000, 268.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][18], 144.000, 32.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][18], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][18], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][18], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][18], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][18], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][18], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][18], 1);

    LoginStreetHome[playerid][19] = CreatePlayerTextDraw(playerid, 294.000, 261.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][19], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][19], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][19], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][19], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][19], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][19], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][19], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][19], 1);

    LoginStreetHome[playerid][20] = CreatePlayerTextDraw(playerid, 428.000, 261.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][20], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][20], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][20], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][20], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][20], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][20], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][20], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][20], 1);

    LoginStreetHome[playerid][21] = CreatePlayerTextDraw(playerid, 428.000, 290.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][21], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][21], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][21], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][21], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][21], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][21], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][21], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][21], 1);

    LoginStreetHome[playerid][22] = CreatePlayerTextDraw(playerid, 294.000, 290.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][22], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][22], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][22], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][22], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][22], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][22], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][22], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][22], 1);

    LoginStreetHome[playerid][23] = CreatePlayerTextDraw(playerid, 304.000, 264.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][23], 134.000, 40.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][23], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][23], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][23], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][23], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][23], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][23], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][23], 1);

    LoginStreetHome[playerid][24] = CreatePlayerTextDraw(playerid, 447.000, 161.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][24], 136.000, 138.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][24], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][24], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][24], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][24], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][24], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][24], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][24], 1);

    LoginStreetHome[playerid][25] = CreatePlayerTextDraw(playerid, 445.000, 152.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][25], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][25], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][25], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][25], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][25], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][25], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][25], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][25], 1);

    LoginStreetHome[playerid][26] = CreatePlayerTextDraw(playerid, 570.000, 152.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][26], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][26], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][26], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][26], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][26], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][26], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][26], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][26], 1);

    LoginStreetHome[playerid][27] = CreatePlayerTextDraw(playerid, 570.000, 291.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][27], 16.000, 17.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][27], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][27], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][27], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][27], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][27], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][27], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][27], 1);

    LoginStreetHome[playerid][28] = CreatePlayerTextDraw(playerid, 445.000, 289.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][28], 15.000, 19.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][28], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][28], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][28], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][28], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][28], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][28], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][28], 1);

    LoginStreetHome[playerid][29] = CreatePlayerTextDraw(playerid, 451.000, 155.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][29], 127.000, 149.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][29], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][29], -1352012033);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][29], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][29], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][29], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][29], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][29], 1);

    LoginStreetHome[playerid][30] = CreatePlayerTextDraw(playerid, 113.000, 165.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][30], 158.000, 19.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][30], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][30], 255);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][30], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][30], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][30], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][30], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][30], 1);

    LoginStreetHome[playerid][31] = CreatePlayerTextDraw(playerid, 113.000, 209.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][31], 158.000, 19.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][31], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][31], 255);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][31], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][31], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][31], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][31], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][31], 1);
    PlayerTextDrawSetSelectable(playerid, LoginStreetHome[playerid][31], 1);

    LoginStreetHome[playerid][32] = CreatePlayerTextDraw(playerid, 158.000, 259.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][32], 61.000, 10.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][32], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][32], 60);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][32], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][32], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][32], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][32], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][32], 1);
    PlayerTextDrawSetSelectable(playerid, LoginStreetHome[playerid][32], 1);

    LoginStreetHome[playerid][33] = CreatePlayerTextDraw(playerid, 175.000, 130.000, "LOGIN");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][33], 0.338, 1.600);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][33], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][33], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][33], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][33], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][33], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][33], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][33], 1);

    LoginStreetHome[playerid][34] = CreatePlayerTextDraw(playerid, 114.000, 155.000, "Username");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][34], 0.138, 0.898);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][34], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][34], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][34], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][34], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][34], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][34], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][34], 1);

    LoginStreetHome[playerid][35] = CreatePlayerTextDraw(playerid, 114.000, 200.000, "Password");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][35], 0.138, 0.898);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][35], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][35], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][35], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][35], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][35], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][35], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][35], 1);

    LoginStreetHome[playerid][36] = CreatePlayerTextDraw(playerid, 117.000, 169.000, "ARIYA");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][36], 0.158, 0.898);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][36], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][36], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][36], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][36], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][36], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][36], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][36], 1);

    LoginStreetHome[playerid][37] = CreatePlayerTextDraw(playerid, 189.000, 214.000, "_");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][37], 0.158, 0.898);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][37], 2);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][37], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][37], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][37], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][37], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][37], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][37], 1);

    LoginStreetHome[playerid][38] = CreatePlayerTextDraw(playerid, 189.000, 260.000, "Submit");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][38], 0.158, 0.799);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][38], 2);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][38], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][38], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][38], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][38], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][38], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][38], 1);

    LoginStreetHome[playerid][39] = CreatePlayerTextDraw(playerid, 324.000, 119.000, "Welcome To");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][39], 0.518, 2.698);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][39], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][39], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][39], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][39], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][39], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][39], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][39], 1);

    LoginStreetHome[playerid][40] = CreatePlayerTextDraw(playerid, 430.000, 119.000, "StreetHome Roleplay");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][40], 0.518, 2.698);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][40], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][40], 12582911);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][40], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][40], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][40], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][40], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][40], 1);

    LoginStreetHome[playerid][41] = CreatePlayerTextDraw(playerid, 303.000, 161.000, "Patuhi Aturan Server :");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][41], 0.209, 1.399);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][41], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][41], -16776961);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][41], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][41], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][41], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][41], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][41], 1);

    LoginStreetHome[playerid][42] = CreatePlayerTextDraw(playerid, 303.000, 180.000, "1. Dilarang Melanggar BR");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][42], 0.168, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][42], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][42], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][42], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][42], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][42], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][42], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][42], 1);

    LoginStreetHome[playerid][43] = CreatePlayerTextDraw(playerid, 303.000, 192.000, "2. Saling Respect Sesama Player");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][43], 0.168, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][43], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][43], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][43], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][43], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][43], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][43], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][43], 1);

    LoginStreetHome[playerid][44] = CreatePlayerTextDraw(playerid, 303.000, 204.000, "3. Dilarang Insult OOC");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][44], 0.168, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][44], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][44], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][44], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][44], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][44], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][44], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][44], 1);

    LoginStreetHome[playerid][45] = CreatePlayerTextDraw(playerid, 303.000, 216.000, "4. Dilarang Mengunakan File Ilegal");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][45], 0.168, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][45], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][45], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][45], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][45], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][45], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][45], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][45], 1);

    LoginStreetHome[playerid][46] = CreatePlayerTextDraw(playerid, 303.000, 228.000, "5. Dilarang Exploiting Bug");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][46], 0.168, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][46], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][46], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][46], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][46], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][46], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][46], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][46], 1);

    LoginStreetHome[playerid][47] = CreatePlayerTextDraw(playerid, 303.000, 272.000, "Owned By:");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][47], 0.168, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][47], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][47], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][47], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][47], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][47], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][47], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][47], 1);

    LoginStreetHome[playerid][48] = CreatePlayerTextDraw(playerid, 303.000, 283.000, "Developer:");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][48], 0.168, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][48], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][48], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][48], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][48], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][48], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][48], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][48], 1);

    LoginStreetHome[playerid][49] = CreatePlayerTextDraw(playerid, 336.000, 272.000, "Ariya");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][49], 0.168, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][49], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][49], -65281);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][49], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][49], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][49], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][49], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][49], 1);

    LoginStreetHome[playerid][50] = CreatePlayerTextDraw(playerid, 336.000, 283.000, "Ariya");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][50], 0.168, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][50], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][50], -65281);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][50], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][50], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][50], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][50], 1);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][50], 1);

    LoginStreetHome[playerid][51] = CreatePlayerTextDraw(playerid, 494.000, 175.000, "D");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][51], 1.108, 9.300);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][51], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][51], 12582911);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][51], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][51], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][51], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][51], 2);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][51], 1);

    LoginStreetHome[playerid][52] = CreatePlayerTextDraw(playerid, 502.000, 200.000, "D");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][52], 0.479, 4.399);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][52], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][52], 12582911);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][52], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][52], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][52], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][52], 2);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][52], 1);

    LoginStreetHome[playerid][53] = CreatePlayerTextDraw(playerid, 501.000, 209.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginStreetHome[playerid][53], 14.000, 27.000);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][53], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][53], 12582911);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][53], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][53], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][53], 255);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][53], 4);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][53], 1);

    LoginStreetHome[playerid][54] = CreatePlayerTextDraw(playerid, 524.000, 227.000, "UNIA");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][54], 0.167, 0.999);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][54], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][54], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][54], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][54], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][54], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][54], 2);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][54], 1);

    LoginStreetHome[playerid][55] = CreatePlayerTextDraw(playerid, 524.000, 235.000, "roleplay");
    PlayerTextDrawLetterSize(playerid, LoginStreetHome[playerid][55], 0.127, 0.898);
    PlayerTextDrawAlignment(playerid, LoginStreetHome[playerid][55], 1);
    PlayerTextDrawColor(playerid, LoginStreetHome[playerid][55], -1);
    PlayerTextDrawSetShadow(playerid, LoginStreetHome[playerid][55], 0);
    PlayerTextDrawSetOutline(playerid, LoginStreetHome[playerid][55], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginStreetHome[playerid][55], 150);
    PlayerTextDrawFont(playerid, LoginStreetHome[playerid][55], 2);
    PlayerTextDrawSetProportional(playerid, LoginStreetHome[playerid][55], 1);

	//CreateKarakter
    CreateKarakter[playerid][0] = CreatePlayerTextDraw(playerid, 259.000, 110.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][0], 134.000, 19.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][0], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][0], -156);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][0], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][0], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][0], 1);

    CreateKarakter[playerid][1] = CreatePlayerTextDraw(playerid, 259.000, 132.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][1], 134.000, 49.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][1], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][1], -156);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][1], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][1], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][1], 1);

    CreateKarakter[playerid][2] = CreatePlayerTextDraw(playerid, 266.000, 143.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][2], 52.000, 29.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][2], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][2], -156);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][2], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][2], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][2], 1);
    PlayerTextDrawSetSelectable(playerid, CreateKarakter[playerid][2], 1);

    CreateKarakter[playerid][3] = CreatePlayerTextDraw(playerid, 333.000, 143.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][3], 52.000, 29.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][3], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][3], -156);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][3], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][3], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][3], 1);
    PlayerTextDrawSetSelectable(playerid, CreateKarakter[playerid][3], 1);

    CreateKarakter[playerid][4] = CreatePlayerTextDraw(playerid, 259.000, 185.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][4], 134.000, 19.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][4], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][4], -156);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][4], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][4], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][4], 1);
    PlayerTextDrawSetSelectable(playerid, CreateKarakter[playerid][4], 1);

    CreateKarakter[playerid][5] = CreatePlayerTextDraw(playerid, 259.000, 208.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][5], 134.000, 19.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][5], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][5], -156);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][5], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][5], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][5], 1);
    PlayerTextDrawSetSelectable(playerid, CreateKarakter[playerid][5], 1);

    CreateKarakter[playerid][6] = CreatePlayerTextDraw(playerid, 259.000, 231.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][6], 134.000, 19.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][6], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][6], -156);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][6], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][6], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][6], 1);
    PlayerTextDrawSetSelectable(playerid, CreateKarakter[playerid][6], 1);

    CreateKarakter[playerid][7] = CreatePlayerTextDraw(playerid, 259.000, 254.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][7], 134.000, 19.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][7], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][7], -156);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][7], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][7], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][7], 1);
    PlayerTextDrawSetSelectable(playerid, CreateKarakter[playerid][7], 1);

    CreateKarakter[playerid][8] = CreatePlayerTextDraw(playerid, 259.000, 277.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][8], 134.000, 19.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][8], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][8], -156);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][8], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][8], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][8], 1);
    PlayerTextDrawSetSelectable(playerid, CreateKarakter[playerid][8], 1);

    CreateKarakter[playerid][9] = CreatePlayerTextDraw(playerid, 259.000, 301.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][9], 64.000, 24.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][9], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][9], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][9], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][9], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][9], 1);
    PlayerTextDrawSetSelectable(playerid, CreateKarakter[playerid][9], 1);

    CreateKarakter[playerid][10] = CreatePlayerTextDraw(playerid, 330.000, 301.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][10], 64.000, 24.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][10], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][10], -16776961);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][10], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][10], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][10], 1);
    PlayerTextDrawSetSelectable(playerid, CreateKarakter[playerid][10], 1);

    CreateKarakter[playerid][11] = CreatePlayerTextDraw(playerid, 248.000, 104.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][11], 156.000, 1.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][11], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][11], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][11], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][11], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][11], 1);

    CreateKarakter[playerid][12] = CreatePlayerTextDraw(playerid, 287.000, 104.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][12], 70.000, 1.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][12], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][12], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][12], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][12], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][12], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][12], 1);

    CreateKarakter[playerid][13] = CreatePlayerTextDraw(playerid, 264.000, 78.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][13], 8.000, 9.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][13], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][13], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][13], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][13], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][13], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][13], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][13], 1);

    CreateKarakter[playerid][14] = CreatePlayerTextDraw(playerid, 271.000, 74.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][14], 8.000, 9.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][14], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][14], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][14], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][14], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][14], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][14], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][14], 1);

    CreateKarakter[playerid][15] = CreatePlayerTextDraw(playerid, 257.000, 74.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][15], 8.000, 9.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][15], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][15], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][15], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][15], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][15], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][15], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][15], 1);

    CreateKarakter[playerid][16] = CreatePlayerTextDraw(playerid, 254.000, 80.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][16], 14.000, 11.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][16], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][16], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][16], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][16], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][16], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][16], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][16], 1);

    CreateKarakter[playerid][17] = CreatePlayerTextDraw(playerid, 258.000, 82.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][17], 6.000, 7.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][17], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][17], 1768516095);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][17], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][17], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][17], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][17], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][17], 1);

    CreateKarakter[playerid][18] = CreatePlayerTextDraw(playerid, 260.000, 81.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][18], 2.000, 10.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][18], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][18], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][18], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][18], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][18], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][18], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][18], 1);

    CreateKarakter[playerid][19] = CreatePlayerTextDraw(playerid, 261.000, 84.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][19], 14.000, 11.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][19], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][19], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][19], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][19], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][19], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][19], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][19], 1);

    CreateKarakter[playerid][20] = CreatePlayerTextDraw(playerid, 265.000, 86.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][20], 6.000, 7.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][20], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][20], 1768516095);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][20], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][20], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][20], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][20], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][20], 1);

    CreateKarakter[playerid][21] = CreatePlayerTextDraw(playerid, 267.000, 84.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][21], 2.000, 10.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][21], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][21], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][21], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][21], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][21], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][21], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][21], 1);

    CreateKarakter[playerid][22] = CreatePlayerTextDraw(playerid, 268.000, 80.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][22], 14.000, 11.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][22], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][22], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][22], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][22], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][22], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][22], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][22], 1);

    CreateKarakter[playerid][23] = CreatePlayerTextDraw(playerid, 272.000, 82.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][23], 6.000, 7.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][23], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][23], 1768516095);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][23], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][23], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][23], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][23], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][23], 1);

    CreateKarakter[playerid][24] = CreatePlayerTextDraw(playerid, 274.000, 81.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, CreateKarakter[playerid][24], 2.000, 10.000);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][24], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][24], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][24], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][24], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][24], 255);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][24], 4);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][24], 1);

    CreateKarakter[playerid][25] = CreatePlayerTextDraw(playerid, 282.000, 72.000, "INDENTITY CREATION");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][25], 0.280, 1.600);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][25], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][25], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][25], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][25], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][25], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][25], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][25], 1);

    CreateKarakter[playerid][26] = CreatePlayerTextDraw(playerid, 283.000, 85.000, "Inter you charater details");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][26], 0.119, 0.898);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][26], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][26], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][26], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][26], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][26], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][26], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][26], 1);

    CreateKarakter[playerid][27] = CreatePlayerTextDraw(playerid, 305.000, 115.000, "Gender Maker");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][27], 0.159, 0.999);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][27], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][27], 12582911);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][27], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][27], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][27], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][27], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][27], 1);

    CreateKarakter[playerid][28] = CreatePlayerTextDraw(playerid, 284.000, 151.000, "Pria");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][28], 0.230, 1.299);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][28], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][28], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][28], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][28], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][28], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][28], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][28], 1);

    CreateKarakter[playerid][29] = CreatePlayerTextDraw(playerid, 346.000, 151.000, "Wanita");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][29], 0.230, 1.299);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][29], 1);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][29], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][29], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][29], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][29], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][29], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][29], 1);

    CreateKarakter[playerid][30] = CreatePlayerTextDraw(playerid, 323.000, 189.000, "Nama Karakter");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][30], 0.189, 0.999);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][30], 2);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][30], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][30], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][30], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][30], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][30], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][30], 1);

    CreateKarakter[playerid][31] = CreatePlayerTextDraw(playerid, 323.000, 212.000, "Tinggi Badan");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][31], 0.189, 0.999);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][31], 2);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][31], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][31], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][31], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][31], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][31], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][31], 1);

    CreateKarakter[playerid][32] = CreatePlayerTextDraw(playerid, 323.000, 235.000, "Berat Badan");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][32], 0.189, 0.999);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][32], 2);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][32], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][32], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][32], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][32], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][32], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][32], 1);

    CreateKarakter[playerid][33] = CreatePlayerTextDraw(playerid, 323.000, 258.000, "Tanggal Lahir");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][33], 0.189, 0.999);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][33], 2);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][33], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][33], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][33], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][33], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][33], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][33], 1);

    CreateKarakter[playerid][34] = CreatePlayerTextDraw(playerid, 323.000, 281.000, "Asal Karakter");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][34], 0.189, 0.999);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][34], 2);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][34], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][34], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][34], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][34], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][34], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][34], 1);

    CreateKarakter[playerid][35] = CreatePlayerTextDraw(playerid, 291.000, 307.000, "Create");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][35], 0.219, 1.098);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][35], 2);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][35], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][35], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][35], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][35], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][35], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][35], 1);

    CreateKarakter[playerid][36] = CreatePlayerTextDraw(playerid, 362.000, 307.000, "Cancel");
    PlayerTextDrawLetterSize(playerid, CreateKarakter[playerid][36], 0.219, 1.098);
    PlayerTextDrawAlignment(playerid, CreateKarakter[playerid][36], 2);
    PlayerTextDrawColor(playerid, CreateKarakter[playerid][36], -1);
    PlayerTextDrawSetShadow(playerid, CreateKarakter[playerid][36], 0);
    PlayerTextDrawSetOutline(playerid, CreateKarakter[playerid][36], 0);
    PlayerTextDrawBackgroundColor(playerid, CreateKarakter[playerid][36], 150);
    PlayerTextDrawFont(playerid, CreateKarakter[playerid][36], 1);
    PlayerTextDrawSetProportional(playerid, CreateKarakter[playerid][36], 1);
	
	// Opsi Toko Baju
	SelectionClothesStore[playerid][0] = CreatePlayerTextDraw(playerid, 239.000000, 395.000000, "01/100");
	PlayerTextDrawFont(playerid, SelectionClothesStore[playerid][0], 1);
	PlayerTextDrawLetterSize(playerid, SelectionClothesStore[playerid][0], 0.195831, 1.599997);
	PlayerTextDrawTextSize(playerid, SelectionClothesStore[playerid][0], 400.000000, 32.000000);
	PlayerTextDrawSetOutline(playerid, SelectionClothesStore[playerid][0], 0);
	PlayerTextDrawSetShadow(playerid, SelectionClothesStore[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, SelectionClothesStore[playerid][0], 2);
	PlayerTextDrawColor(playerid, SelectionClothesStore[playerid][0], -1);
	PlayerTextDrawBackgroundColor(playerid, SelectionClothesStore[playerid][0], 255);
	PlayerTextDrawBoxColor(playerid, SelectionClothesStore[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, SelectionClothesStore[playerid][0], 0);
	PlayerTextDrawSetProportional(playerid, SelectionClothesStore[playerid][0], 1);
	PlayerTextDrawSetSelectable(playerid, SelectionClothesStore[playerid][0], 0);
	
	//
	PlayerTextdraws[playerid][textdraw_drugeffect] = CreatePlayerTextDraw(playerid, 0.000000, 0.000000, "_");
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 1);
	PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 0.000000, 480.000000);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], -1);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 0);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 1);
	PlayerTextDrawUseBox(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 1);
	PlayerTextDrawBoxColor(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 1482184789);
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 640.000000, 42.000000);
	PlayerTextDrawSetSelectable(playerid, PlayerTextdraws[playerid][textdraw_drugeffect], 0);

	// box
    PlayerTextdraws[playerid][textdraw_trash] = CreatePlayerTextDraw(playerid, 32.000000, 290.000000, "Vehicle Capacity (0/10)");
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_trash], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_trash], 1);
	PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_trash], 0.200000, 1.000000);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_trash], -1);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_trash], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_trash], 1);
	PlayerTextDrawSetSelectable(playerid, PlayerTextdraws[playerid][textdraw_trash], 0);


	//Spectate Update
	PlayerTextdraws[playerid][textdraw_spectate] = CreatePlayerTextDraw(playerid, 328.000000, 327.000000, "~g~Devin Mutteki (0)~n~Cash: ~y~$500.0~n~~w~HP: ~y~100~n~~w~AP: ~y~100~n~~w~Int: ~y~0~n~~w~World: ~y~0~n~~w~FPS: ~y~100 ~w~Ping:");
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_spectate], 1);
	PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_spectate], 0.516666, 1.400001);
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_spectate], 400.000000, 192.000000);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_spectate], 0);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_spectate], 1);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_spectate], 2);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_spectate], -1);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_spectate], 255);
	PlayerTextDrawBoxColor(playerid, PlayerTextdraws[playerid][textdraw_spectate], 100);
	PlayerTextDrawUseBox(playerid, PlayerTextdraws[playerid][textdraw_spectate], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_spectate], 1);
	PlayerTextDrawSetSelectable(playerid, PlayerTextdraws[playerid][textdraw_spectate], 0);

	//Notifikasi
	PlayerTextdraws[playerid][textdraw_footer][0] = CreatePlayerTextDraw(playerid, 6.000000, 273.000000, "~n~~n~Tidak ada trailer yang tersambung di road train ini.");
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 1);
	PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 0.204165, 1.250000);
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 147.500000, 17.000000);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 0);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 0);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_footer][0], -1);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 255);
	PlayerTextDrawBoxColor(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 150);
	PlayerTextDrawUseBox(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 1);
	PlayerTextDrawSetSelectable(playerid, PlayerTextdraws[playerid][textdraw_footer][0], 0);

	PlayerTextdraws[playerid][textdraw_footer][1] = CreatePlayerTextDraw(playerid, 30.000000, 277.000000, "VEHICLE");
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 1);
	PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 0.204165, 1.250000);
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 147.500000, 17.000000);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 0);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 0);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_footer][1], -1094795521);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 255);
	PlayerTextDrawBoxColor(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 150);
	PlayerTextDrawUseBox(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 0);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 1);
	PlayerTextDrawSetSelectable(playerid, PlayerTextdraws[playerid][textdraw_footer][1], 0);

	NotifyCountTD[playerid] = CreatePlayerTextDraw(playerid, 611.000000, 109.000000, "99+");
	PlayerTextDrawFont(playerid, NotifyCountTD[playerid], 1);
	PlayerTextDrawLetterSize(playerid, NotifyCountTD[playerid], 0.120833, 0.850000);
	PlayerTextDrawTextSize(playerid, NotifyCountTD[playerid], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, NotifyCountTD[playerid], 0);
	PlayerTextDrawSetShadow(playerid, NotifyCountTD[playerid], 0);
	PlayerTextDrawAlignment(playerid, NotifyCountTD[playerid], 2);
	PlayerTextDrawColor(playerid, NotifyCountTD[playerid], -1);
	PlayerTextDrawBackgroundColor(playerid, NotifyCountTD[playerid], 255);
	PlayerTextDrawBoxColor(playerid, NotifyCountTD[playerid], 50);
	PlayerTextDrawUseBox(playerid, NotifyCountTD[playerid], 0);
	PlayerTextDrawSetProportional(playerid, NotifyCountTD[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, NotifyCountTD[playerid], 0);


	RadioTD[playerid] = CreatePlayerTextDraw(playerid, 479.000000, 402.000000, "0");
	PlayerTextDrawFont(playerid, RadioTD[playerid], 3);
	PlayerTextDrawLetterSize(playerid, RadioTD[playerid], 0.391665, 1.250000);
	PlayerTextDrawTextSize(playerid, RadioTD[playerid], 524.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, RadioTD[playerid], 0);
	PlayerTextDrawSetShadow(playerid, RadioTD[playerid], 0);
	PlayerTextDrawAlignment(playerid, RadioTD[playerid], 3);
	PlayerTextDrawColor(playerid, RadioTD[playerid], 255);
	PlayerTextDrawBackgroundColor(playerid, RadioTD[playerid], 255);
	PlayerTextDrawBoxColor(playerid, RadioTD[playerid], 50);
	PlayerTextDrawUseBox(playerid, RadioTD[playerid], 0);
	PlayerTextDrawSetProportional(playerid, RadioTD[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, RadioTD[playerid], 1);

	// Dealer
    DealerTDV2[playerid][0] = CreatePlayerTextDraw(playerid, 400.000000, 390.000000, "$00,000");
    PlayerTextDrawFont(playerid, DealerTDV2[playerid][0], 1);
    PlayerTextDrawLetterSize(playerid, DealerTDV2[playerid][0], 0.216666, 1.100000);
    PlayerTextDrawTextSize(playerid, DealerTDV2[playerid][0], 400.000000, 17.000000);
    PlayerTextDrawSetOutline(playerid, DealerTDV2[playerid][0], 0);
    PlayerTextDrawSetShadow(playerid, DealerTDV2[playerid][0], 0);
    PlayerTextDrawAlignment(playerid, DealerTDV2[playerid][0], 1);
    PlayerTextDrawColor(playerid, DealerTDV2[playerid][0], -1);
    PlayerTextDrawBackgroundColor(playerid, DealerTDV2[playerid][0], 255);
    PlayerTextDrawBoxColor(playerid, DealerTDV2[playerid][0], 50);
    PlayerTextDrawUseBox(playerid, DealerTDV2[playerid][0], 0);
    PlayerTextDrawSetProportional(playerid, DealerTDV2[playerid][0], 1);
    PlayerTextDrawSetSelectable(playerid, DealerTDV2[playerid][0], 0);

    DealerTDV2[playerid][1] = CreatePlayerTextDraw(playerid, 358.000000, 405.000000, "00/00");
    PlayerTextDrawFont(playerid, DealerTDV2[playerid][1], 1);
    PlayerTextDrawLetterSize(playerid, DealerTDV2[playerid][1], 0.216666, 1.100000);
    PlayerTextDrawTextSize(playerid, DealerTDV2[playerid][1], 400.000000, 17.000000);
    PlayerTextDrawSetOutline(playerid, DealerTDV2[playerid][1], 0);
    PlayerTextDrawSetShadow(playerid, DealerTDV2[playerid][1], 0);
    PlayerTextDrawAlignment(playerid, DealerTDV2[playerid][1], 1);
    PlayerTextDrawColor(playerid, DealerTDV2[playerid][1], -1);
    PlayerTextDrawBackgroundColor(playerid, DealerTDV2[playerid][1], 255);
    PlayerTextDrawBoxColor(playerid, DealerTDV2[playerid][1], 50);
    PlayerTextDrawUseBox(playerid, DealerTDV2[playerid][1], 0);
    PlayerTextDrawSetProportional(playerid, DealerTDV2[playerid][1], 1);
    PlayerTextDrawSetSelectable(playerid, DealerTDV2[playerid][1], 0);

    DealerTDV2[playerid][2] = CreatePlayerTextDraw(playerid, 437.000000, 358.000000, "Sultan");
    PlayerTextDrawFont(playerid, DealerTDV2[playerid][2], 1);
    PlayerTextDrawLetterSize(playerid, DealerTDV2[playerid][2], 0.216666, 1.100000);
    PlayerTextDrawTextSize(playerid, DealerTDV2[playerid][2], 400.000000, 17.000000);
    PlayerTextDrawSetOutline(playerid, DealerTDV2[playerid][2], 0);
    PlayerTextDrawSetShadow(playerid, DealerTDV2[playerid][2], 0);
    PlayerTextDrawAlignment(playerid, DealerTDV2[playerid][2], 1);
    PlayerTextDrawColor(playerid, DealerTDV2[playerid][2], -1);
    PlayerTextDrawBackgroundColor(playerid, DealerTDV2[playerid][2], 255);
    PlayerTextDrawBoxColor(playerid, DealerTDV2[playerid][2], 50);
    PlayerTextDrawUseBox(playerid, DealerTDV2[playerid][2], 0);
    PlayerTextDrawSetProportional(playerid, DealerTDV2[playerid][2], 1);
    PlayerTextDrawSetSelectable(playerid, DealerTDV2[playerid][2], 0);

	TextInfo[playerid][0] = CreatePlayerTextDraw(playerid, 551.000, 432.000, "ID : 0 Citizen - Lumberjack");
	PlayerTextDrawLetterSize(playerid, TextInfo[playerid][0], 0.108, 0.888);
	PlayerTextDrawAlignment(playerid, TextInfo[playerid][0], 1);
	PlayerTextDrawColor(playerid, TextInfo[playerid][0], -1);
	PlayerTextDrawSetShadow(playerid, TextInfo[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, TextInfo[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, TextInfo[playerid][0], 150);
	PlayerTextDrawFont(playerid, TextInfo[playerid][0], 1);
	PlayerTextDrawSetProportional(playerid, TextInfo[playerid][0], 1);

	/*oxtarget1[0] = TextDrawCreate(310.000, 179.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget1[0], 18.000, 16.000);
    TextDrawAlignment(oxtarget1[0], 1);
    TextDrawColor(oxtarget1[0], 1768516095);
   	TextDrawSetShadow(oxtarget1[0], 0);
    TextDrawSetOutline(oxtarget1[0], 0);
    TextDrawBackgroundColor(oxtarget1[0], 255);
    TextDrawFont(oxtarget1[0], 4);
    TextDrawSetProportional(oxtarget1[0], 1);
    TextDrawSetSelectable(oxtarget1[0], 1);

    oxtarget1[1] = TextDrawCreate(316.000, 182.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget1[1], 13.000, 10.000);
    TextDrawAlignment(oxtarget1[1], 1);
    TextDrawColor(oxtarget1[1], 1768516095);
   	TextDrawSetShadow(oxtarget1[1], 0);
    TextDrawSetOutline(oxtarget1[1], 0);
    TextDrawBackgroundColor(oxtarget1[1], 255);
    TextDrawFont(oxtarget1[1], 4);
    TextDrawSetProportional(oxtarget1[1], 1);

    oxtarget1[2] = TextDrawCreate(309.000, 182.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget1[2], 13.000, 10.000);
    TextDrawAlignment(oxtarget1[2], 1);
    TextDrawColor(oxtarget1[2], 1768516095);
   	TextDrawSetShadow(oxtarget1[2], 0);
    TextDrawSetOutline(oxtarget1[2], 0);
    TextDrawBackgroundColor(oxtarget1[2], 255);
    TextDrawFont(oxtarget1[2], 4);
    TextDrawSetProportional(oxtarget1[2], 1);

    oxtarget1[3] = TextDrawCreate(314.000, 182.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget1[3], 10.000, 10.000);
    TextDrawAlignment(oxtarget1[3], 1);
    TextDrawColor(oxtarget1[3], -1);
   	TextDrawSetShadow(oxtarget1[3], 0);
    TextDrawSetOutline(oxtarget1[3], 0);
    TextDrawBackgroundColor(oxtarget1[3], 255);
    TextDrawFont(oxtarget1[3], 4);
    TextDrawSetProportional(oxtarget1[3], 1);

    oxtarget1[4] = TextDrawCreate(316.000, 184.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget1[4], 6.000, 6.000);
    TextDrawAlignment(oxtarget1[4], 1);
    TextDrawColor(oxtarget1[4], 1768516095);
   	TextDrawSetShadow(oxtarget1[4], 0);
    TextDrawSetOutline(oxtarget1[4], 0);
    TextDrawBackgroundColor(oxtarget1[4], 255);
    TextDrawFont(oxtarget1[4], 4);
    TextDrawSetProportional(oxtarget1[4], 1);
    TextDrawTextSize(oxtarget1[0], 18.000, 16.000);
    TextDrawAlignment(oxtarget1[0], 1);
    TextDrawColor(oxtarget1[0], 1768516095);
   	TextDrawSetShadow(oxtarget1[0], 0);
    TextDrawSetOutline(oxtarget1[0], 0);
    TextDrawBackgroundColor(oxtarget1[0], 255);
    TextDrawFont(oxtarget1[0], 4);
    TextDrawSetProportional(oxtarget1[0], 1);
    TextDrawSetSelectable(oxtarget1[0], 1);

	//ox target
    oxtarget[0] = TextDrawCreate(310.000, 179.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget[0], 18.000, 16.000);
    TextDrawAlignment(oxtarget[0], 1);
    TextDrawColor(oxtarget[0], -1811885057);
   	TextDrawSetShadow(oxtarget[0], 0);
    TextDrawSetOutline(oxtarget[0], 0);
    TextDrawBackgroundColor(oxtarget[0], 255);
    TextDrawFont(oxtarget[0], 4);
    TextDrawSetProportional(oxtarget[0], 1);
    TextDrawSetSelectable(oxtarget[0], 1);

    oxtarget[1] = TextDrawCreate(316.000, 182.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget[1], 13.000, 10.000);
    TextDrawAlignment(oxtarget[1], 1);
    TextDrawColor(oxtarget[1], -1811885057);
   	TextDrawSetShadow(oxtarget[1], 0);
    TextDrawSetOutline(oxtarget[1], 0);
    TextDrawBackgroundColor(oxtarget[1], 255);
    TextDrawFont(oxtarget[1], 4);
    TextDrawSetProportional(oxtarget[1], 1);

    oxtarget[2] = TextDrawCreate(309.000, 182.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget[2], 13.000, 10.000);
    TextDrawAlignment(oxtarget[2], 1);
    TextDrawColor(oxtarget[2], -1811885057);
   	TextDrawSetShadow(oxtarget[2], 0);
    TextDrawSetOutline(oxtarget[2], 0);
    TextDrawBackgroundColor(oxtarget[2], 255);
    TextDrawFont(oxtarget[2], 4);
    TextDrawSetProportional(oxtarget[2], 1);

    oxtarget[3] = TextDrawCreate(314.000, 182.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget[3], 10.000, 10.000);
    TextDrawAlignment(oxtarget[3], 1);
    TextDrawColor(oxtarget[3], -1);
   	TextDrawSetShadow(oxtarget[3], 0);
    TextDrawSetOutline(oxtarget[3], 0);
    TextDrawBackgroundColor(oxtarget[3], 255);
    TextDrawFont(oxtarget[3], 4);
    TextDrawSetProportional(oxtarget[3], 1);

    oxtarget[4] = TextDrawCreate(316.000, 184.000, "LD_BEAT:chit");
    TextDrawTextSize(oxtarget[4], 6.000, 6.000);
    TextDrawAlignment(oxtarget[4], 1);
    TextDrawColor(oxtarget[4], -1724723969);
   	TextDrawSetShadow(oxtarget[4], 0);
    TextDrawSetOutline(oxtarget[4], 0);
    TextDrawBackgroundColor(oxtarget[4], 255);
    TextDrawFont(oxtarget[4], 4);
    TextDrawSetProportional(oxtarget[4], 1);

    oxtarget[5] = TextDrawCreate(329.000, 181.000, "LD_SPAC:white");
    TextDrawTextSize(oxtarget[5], 2.000, 13.000);
    TextDrawAlignment(oxtarget[5], 1);
    TextDrawColor(oxtarget[5], -1724723969);
   	TextDrawSetShadow(oxtarget[5], 0);
    TextDrawSetOutline(oxtarget[5], 0);
    TextDrawBackgroundColor(oxtarget[5], 255);
    TextDrawFont(oxtarget[5], 4);
    TextDrawSetProportional(oxtarget[5], 1);

    oxtarget[6] = TextDrawCreate(331.000, 181.000, "LD_SPAC:white");
    TextDrawTextSize(oxtarget[6], 36.000, 13.000);
    TextDrawAlignment(oxtarget[6], 1);
    TextDrawColor(oxtarget[6], -2139062017);
   	TextDrawSetShadow(oxtarget[6], 0);
    TextDrawSetOutline(oxtarget[6], 0);
    TextDrawBackgroundColor(oxtarget[6], 255);
    TextDrawFont(oxtarget[6], 4);
    TextDrawSetProportional(oxtarget[6], 1);
    TextDrawSetSelectable(oxtarget[6], 1);

    oxtarget[7] = TextDrawCreate(333.000, 183.000, "Aksi");
    PlayerTextDrawLetterSize(oxtarget[7], 0.200, 0.799);
    TextDrawAlignment(oxtarget[7], 1);
    TextDrawColor(oxtarget[7], -1);
   	TextDrawSetShadow(oxtarget[7], 1);
    TextDrawSetOutline(oxtarget[7], 1);
    TextDrawBackgroundColor(oxtarget[7], -2139062017);
    TextDrawFont(oxtarget[7], 1);
    TextDrawSetProportional(oxtarget[7], 1);*/

	#if defined CIRCLE_HUD
	SPEEDO_FUEL[playerid] = CreatePlayerTextDraw(playerid, 597.000000, 410.000000, "ld_bum:blkdot");
	PlayerTextDrawFont(playerid, SPEEDO_FUEL[playerid], 4);
	PlayerTextDrawLetterSize(playerid, SPEEDO_FUEL[playerid], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, SPEEDO_FUEL[playerid], 22.000000, 13.000000);
	PlayerTextDrawSetOutline(playerid, SPEEDO_FUEL[playerid], 1);
	PlayerTextDrawSetShadow(playerid, SPEEDO_FUEL[playerid], 0);
	PlayerTextDrawAlignment(playerid, SPEEDO_FUEL[playerid], 1);
	PlayerTextDrawColor(playerid, SPEEDO_FUEL[playerid], 1097458175);
	PlayerTextDrawBackgroundColor(playerid, SPEEDO_FUEL[playerid], 255);
	PlayerTextDrawBoxColor(playerid, SPEEDO_FUEL[playerid], 50);
	PlayerTextDrawUseBox(playerid, SPEEDO_FUEL[playerid], 1);
	PlayerTextDrawSetProportional(playerid, SPEEDO_FUEL[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, SPEEDO_FUEL[playerid], 0);

	SPEEDO_SPEED[playerid] = CreatePlayerTextDraw(playerid, 571.000000, 382.000000, "000");
	PlayerTextDrawFont(playerid, SPEEDO_SPEED[playerid], 3);
	PlayerTextDrawLetterSize(playerid, SPEEDO_SPEED[playerid], 0.533333, 2.299999);
	PlayerTextDrawTextSize(playerid, SPEEDO_SPEED[playerid], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SPEEDO_SPEED[playerid], 0);
	PlayerTextDrawSetShadow(playerid, SPEEDO_SPEED[playerid], 0);
	PlayerTextDrawAlignment(playerid, SPEEDO_SPEED[playerid], 2);
	PlayerTextDrawColor(playerid, SPEEDO_SPEED[playerid], -1);
	PlayerTextDrawBackgroundColor(playerid, SPEEDO_SPEED[playerid], 255);
	PlayerTextDrawBoxColor(playerid, SPEEDO_SPEED[playerid], 50);
	PlayerTextDrawUseBox(playerid, SPEEDO_SPEED[playerid], 0);
	PlayerTextDrawSetProportional(playerid, SPEEDO_SPEED[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, SPEEDO_SPEED[playerid], 0);

	SPEEDO_TRANSMISSION[playerid] = CreatePlayerTextDraw(playerid, 596.000000, 429.000000, "~B~~h~R ~w~N D");
	PlayerTextDrawFont(playerid, SPEEDO_TRANSMISSION[playerid], 1);
	PlayerTextDrawLetterSize(playerid, SPEEDO_TRANSMISSION[playerid], 0.254166, 1.149999);
	PlayerTextDrawTextSize(playerid, SPEEDO_TRANSMISSION[playerid], 670.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SPEEDO_TRANSMISSION[playerid], 0);
	PlayerTextDrawSetShadow(playerid, SPEEDO_TRANSMISSION[playerid], 0);
	PlayerTextDrawAlignment(playerid, SPEEDO_TRANSMISSION[playerid], 1);
	PlayerTextDrawColor(playerid, SPEEDO_TRANSMISSION[playerid], -1);
	PlayerTextDrawBackgroundColor(playerid, SPEEDO_TRANSMISSION[playerid], 255);
	PlayerTextDrawBoxColor(playerid, SPEEDO_TRANSMISSION[playerid], 50);
	PlayerTextDrawUseBox(playerid, SPEEDO_TRANSMISSION[playerid], 0);
	PlayerTextDrawSetProportional(playerid, SPEEDO_TRANSMISSION[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, SPEEDO_TRANSMISSION[playerid], 0);

	SpeedoLTRP[playerid][0] = CreatePlayerTextDraw(playerid, 145.000, 346.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][0], 45.000, 55.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][0], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][0], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][0], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][0], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][0], 1);

    SpeedoLTRP[playerid][1] = CreatePlayerTextDraw(playerid, 148.000, 349.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][1], 39.000, 49.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][1], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][1], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][1], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][1], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][1], 1);

    SpeedoLTRP[playerid][2] = CreatePlayerTextDraw(playerid, 168.000, 371.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][2], 27.000, 34.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][2], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][2], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][2], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][2], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][2], 1);

    SpeedoLTRP[playerid][3] = CreatePlayerTextDraw(playerid, 170.000, 373.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][3], 23.000, 30.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][3], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][3], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][3], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][3], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][3], 1);

    SpeedoLTRP[playerid][4] = CreatePlayerTextDraw(playerid, 154.000, 386.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][4], 30.000, 7.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][4], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][4], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][4], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][4], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][4], 1);

    SpeedoLTRP[playerid][5] = CreatePlayerTextDraw(playerid, 168.000, 380.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][5], 27.000, 24.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][5], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][5], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][5], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][5], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][5], 1);

    SpeedoLTRP[playerid][6] = CreatePlayerTextDraw(playerid, 161.000, 388.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][6], 30.000, 4.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][6], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][6], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][6], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][6], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][6], 1);

    SpeedoLTRP[playerid][7] = CreatePlayerTextDraw(playerid, 196.000, 369.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][7], 8.000, 33.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][7], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][7], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][7], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][7], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][7], 1);

    SpeedoLTRP[playerid][8] = CreatePlayerTextDraw(playerid, 178.000, 383.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][8], 6.000, 10.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][8], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][8], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][8], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][8], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][8], 1);

    SpeedoLTRP[playerid][9] = CreatePlayerTextDraw(playerid, 177.000, 393.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][9], 8.000, 1.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][9], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][9], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][9], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][9], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][9], 1);

    SpeedoLTRP[playerid][10] = CreatePlayerTextDraw(playerid, 179.000, 388.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][10], 6.000, 1.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][10], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][10], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][10], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][10], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][10], 1);

    SpeedoLTRP[playerid][11] = CreatePlayerTextDraw(playerid, 185.000, 385.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][11], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][11], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][11], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][11], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][11], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][11], 1);

    SpeedoLTRP[playerid][12] = CreatePlayerTextDraw(playerid, 178.500, 385.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][12], 5.000, 3.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][12], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][12], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][12], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][12], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][12], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][12], 1);

    SpeedoLTRP[playerid][13] = CreatePlayerTextDraw(playerid, 166.500, 374.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][13], 16.000, 2.500);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][13], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][13], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][13], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][13], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][13], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][13], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][13], 1);

    SpeedoLTRP[playerid][14] = CreatePlayerTextDraw(playerid, 167.000, 374.000, "KM/H");
    PlayerTextDrawLetterSize(playerid, SpeedoLTRP[playerid][14], 0.140, 0.699);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][14], 2);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][14], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][14], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][14], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][14], 150);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][14], 1);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][14], 1);

    SpeedoLTRP[playerid][15] = CreatePlayerTextDraw(playerid, 167.000, 374.000, "KM/H");
    PlayerTextDrawLetterSize(playerid, SpeedoLTRP[playerid][15], 0.140, 0.699);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][15], 2);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][15], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][15], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][15], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][15], 150);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][15], 1);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][15], 1);

    SpeedoLTRP[playerid][16] = CreatePlayerTextDraw(playerid, 173.000, 407.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][16], 1.000, 13.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][16], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][16], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][16], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][16], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][16], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][16], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][16], 1);

    FUELVALUE[playerid] = CreatePlayerTextDraw(playerid, 197.000, 401.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, FUELVALUE[playerid], 6.000, -31.000);
    PlayerTextDrawAlignment(playerid, FUELVALUE[playerid], 1);
    PlayerTextDrawColor(playerid, FUELVALUE[playerid], -1199174657);
    PlayerTextDrawSetShadow(playerid, FUELVALUE[playerid], 0);
    PlayerTextDrawSetOutline(playerid, FUELVALUE[playerid], 0);
    PlayerTextDrawBackgroundColor(playerid, FUELVALUE[playerid], 255);
    PlayerTextDrawFont(playerid, FUELVALUE[playerid], 4);
    PlayerTextDrawSetProportional(playerid, FUELVALUE[playerid], 1);

    SPEEDSTR[playerid] = CreatePlayerTextDraw(playerid, 167.000, 364.000, "100");
    PlayerTextDrawLetterSize(playerid, SPEEDSTR[playerid], 0.260, 1.099);
    PlayerTextDrawAlignment(playerid, SPEEDSTR[playerid], 2);
    PlayerTextDrawColor(playerid, SPEEDSTR[playerid], -1);
    PlayerTextDrawSetShadow(playerid, SPEEDSTR[playerid], 0);
    PlayerTextDrawSetOutline(playerid, SPEEDSTR[playerid], 0);
    PlayerTextDrawBackgroundColor(playerid, SPEEDSTR[playerid], -1);
    PlayerTextDrawFont(playerid, SPEEDSTR[playerid], 1);
    PlayerTextDrawSetProportional(playerid, SPEEDSTR[playerid], 1);

    ARAHANGINSTR[playerid] = CreatePlayerTextDraw(playerid, 170.000, 407.000, "West");
    PlayerTextDrawLetterSize(playerid, ARAHANGINSTR[playerid], 0.200, 1.099);
    PlayerTextDrawAlignment(playerid, ARAHANGINSTR[playerid], 3);
    PlayerTextDrawColor(playerid, ARAHANGINSTR[playerid], -1);
    PlayerTextDrawSetShadow(playerid, ARAHANGINSTR[playerid], 0);
    PlayerTextDrawSetOutline(playerid, ARAHANGINSTR[playerid], 0);
    PlayerTextDrawBackgroundColor(playerid, ARAHANGINSTR[playerid], 150);
    PlayerTextDrawFont(playerid, ARAHANGINSTR[playerid], 1);
    PlayerTextDrawSetProportional(playerid, ARAHANGINSTR[playerid], 1);

    DAERAHSTR[playerid] = CreatePlayerTextDraw(playerid, 177.000, 407.000, "Los Antos Airprot prot");
    PlayerTextDrawLetterSize(playerid, DAERAHSTR[playerid], 0.200, 1.099);
    PlayerTextDrawAlignment(playerid, DAERAHSTR[playerid], 1);
    PlayerTextDrawColor(playerid, DAERAHSTR[playerid], -1);
    PlayerTextDrawSetShadow(playerid, DAERAHSTR[playerid], 0);
    PlayerTextDrawSetOutline(playerid, DAERAHSTR[playerid], 0);
    PlayerTextDrawBackgroundColor(playerid, DAERAHSTR[playerid], 150);
    PlayerTextDrawFont(playerid, DAERAHSTR[playerid], 1);
    PlayerTextDrawSetProportional(playerid, DAERAHSTR[playerid], 1);

	
	#else
	//speedo
   	SpeedoLTRP[playerid][0] = CreatePlayerTextDraw(playerid, 145.000, 346.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][0], 45.000, 55.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][0], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][0], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][0], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][0], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][0], 1);

    SpeedoLTRP[playerid][1] = CreatePlayerTextDraw(playerid, 148.000, 349.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][1], 39.000, 49.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][1], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][1], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][1], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][1], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][1], 1);

    SpeedoLTRP[playerid][2] = CreatePlayerTextDraw(playerid, 168.000, 371.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][2], 27.000, 34.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][2], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][2], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][2], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][2], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][2], 1);

    SpeedoLTRP[playerid][3] = CreatePlayerTextDraw(playerid, 170.000, 373.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][3], 23.000, 30.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][3], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][3], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][3], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][3], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][3], 1);

    SpeedoLTRP[playerid][4] = CreatePlayerTextDraw(playerid, 154.000, 386.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][4], 30.000, 7.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][4], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][4], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][4], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][4], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][4], 1);

    SpeedoLTRP[playerid][5] = CreatePlayerTextDraw(playerid, 168.000, 380.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][5], 27.000, 24.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][5], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][5], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][5], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][5], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][5], 1);

    SpeedoLTRP[playerid][6] = CreatePlayerTextDraw(playerid, 161.000, 388.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][6], 30.000, 4.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][6], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][6], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][6], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][6], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][6], 1);

    SpeedoLTRP[playerid][7] = CreatePlayerTextDraw(playerid, 196.000, 369.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][7], 8.000, 33.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][7], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][7], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][7], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][7], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][7], 1);

    SpeedoLTRP[playerid][8] = CreatePlayerTextDraw(playerid, 178.000, 383.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][8], 6.000, 10.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][8], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][8], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][8], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][8], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][8], 1);

    SpeedoLTRP[playerid][9] = CreatePlayerTextDraw(playerid, 177.000, 393.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][9], 8.000, 1.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][9], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][9], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][9], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][9], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][9], 1);

    SpeedoLTRP[playerid][10] = CreatePlayerTextDraw(playerid, 179.000, 388.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][10], 6.000, 1.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][10], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][10], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][10], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][10], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][10], 1);

    SpeedoLTRP[playerid][11] = CreatePlayerTextDraw(playerid, 185.000, 385.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][11], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][11], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][11], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][11], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][11], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][11], 1);

    SpeedoLTRP[playerid][12] = CreatePlayerTextDraw(playerid, 178.500, 385.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][12], 5.000, 3.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][12], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][12], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][12], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][12], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][12], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][12], 1);

    SpeedoLTRP[playerid][13] = CreatePlayerTextDraw(playerid, 166.500, 374.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][13], 16.000, 2.500);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][13], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][13], 255);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][13], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][13], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][13], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][13], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][13], 1);

    SpeedoLTRP[playerid][14] = CreatePlayerTextDraw(playerid, 167.000, 374.000, "KM/H");
    PlayerTextDrawLetterSize(playerid, SpeedoLTRP[playerid][14], 0.140, 0.699);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][14], 2);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][14], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][14], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][14], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][14], 150);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][14], 1);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][14], 1);

    SpeedoLTRP[playerid][15] = CreatePlayerTextDraw(playerid, 167.000, 374.000, "KM/H");
    PlayerTextDrawLetterSize(playerid, SpeedoLTRP[playerid][15], 0.140, 0.699);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][15], 2);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][15], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][15], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][15], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][15], 150);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][15], 1);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][15], 1);

    SpeedoLTRP[playerid][16] = CreatePlayerTextDraw(playerid, 173.000, 407.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, SpeedoLTRP[playerid][16], 1.000, 13.000);
    PlayerTextDrawAlignment(playerid, SpeedoLTRP[playerid][16], 1);
    PlayerTextDrawColor(playerid, SpeedoLTRP[playerid][16], -1);
    PlayerTextDrawSetShadow(playerid, SpeedoLTRP[playerid][16], 0);
    PlayerTextDrawSetOutline(playerid, SpeedoLTRP[playerid][16], 0);
    PlayerTextDrawBackgroundColor(playerid, SpeedoLTRP[playerid][16], 255);
    PlayerTextDrawFont(playerid, SpeedoLTRP[playerid][16], 4);
    PlayerTextDrawSetProportional(playerid, SpeedoLTRP[playerid][16], 1);

    FUELVALUE[playerid] = CreatePlayerTextDraw(playerid, 197.000, 401.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, FUELVALUE[playerid], 6.000, -31.000);
    PlayerTextDrawAlignment(playerid, FUELVALUE[playerid], 1);
    PlayerTextDrawColor(playerid, FUELVALUE[playerid], -1199174657);
    PlayerTextDrawSetShadow(playerid, FUELVALUE[playerid], 0);
    PlayerTextDrawSetOutline(playerid, FUELVALUE[playerid], 0);
    PlayerTextDrawBackgroundColor(playerid, FUELVALUE[playerid], 255);
    PlayerTextDrawFont(playerid, FUELVALUE[playerid], 4);
    PlayerTextDrawSetProportional(playerid, FUELVALUE[playerid], 1);

    SPEEDSTR[playerid] = CreatePlayerTextDraw(playerid, 167.000, 364.000, "100");
    PlayerTextDrawLetterSize(playerid, SPEEDSTR[playerid], 0.260, 1.099);
    PlayerTextDrawAlignment(playerid, SPEEDSTR[playerid], 2);
    PlayerTextDrawColor(playerid, SPEEDSTR[playerid], -1);
    PlayerTextDrawSetShadow(playerid, SPEEDSTR[playerid], 0);
    PlayerTextDrawSetOutline(playerid, SPEEDSTR[playerid], 0);
    PlayerTextDrawBackgroundColor(playerid, SPEEDSTR[playerid], -1);
    PlayerTextDrawFont(playerid, SPEEDSTR[playerid], 1);
    PlayerTextDrawSetProportional(playerid, SPEEDSTR[playerid], 1);

    ARAHANGINSTR[playerid] = CreatePlayerTextDraw(playerid, 170.000, 407.000, "West");
    PlayerTextDrawLetterSize(playerid, ARAHANGINSTR[playerid], 0.200, 1.099);
    PlayerTextDrawAlignment(playerid, ARAHANGINSTR[playerid], 3);
    PlayerTextDrawColor(playerid, ARAHANGINSTR[playerid], -1);
    PlayerTextDrawSetShadow(playerid, ARAHANGINSTR[playerid], 0);
    PlayerTextDrawSetOutline(playerid, ARAHANGINSTR[playerid], 0);
    PlayerTextDrawBackgroundColor(playerid, ARAHANGINSTR[playerid], 150);
    PlayerTextDrawFont(playerid, ARAHANGINSTR[playerid], 1);
    PlayerTextDrawSetProportional(playerid, ARAHANGINSTR[playerid], 1);

    DAERAHSTR[playerid] = CreatePlayerTextDraw(playerid, 177.000, 407.000, "Los Antos Airprot prot");
    PlayerTextDrawLetterSize(playerid, DAERAHSTR[playerid], 0.200, 1.099);
    PlayerTextDrawAlignment(playerid, DAERAHSTR[playerid], 1);
    PlayerTextDrawColor(playerid, DAERAHSTR[playerid], -1);
    PlayerTextDrawSetShadow(playerid, DAERAHSTR[playerid], 0);
    PlayerTextDrawSetOutline(playerid, DAERAHSTR[playerid], 0);
    PlayerTextDrawBackgroundColor(playerid, DAERAHSTR[playerid], 150);
    PlayerTextDrawFont(playerid, DAERAHSTR[playerid], 1);
    PlayerTextDrawSetProportional(playerid, DAERAHSTR[playerid], 1);
	
   	SPEEDO_FUEL[playerid] = CreatePlayerTextDraw(playerid, 155.000000, 398.000000, "ld_bum:blkdot");
	PlayerTextDrawFont(playerid, SPEEDO_FUEL[playerid], 4);
	PlayerTextDrawLetterSize(playerid, SPEEDO_FUEL[playerid], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, SPEEDO_FUEL[playerid], 6.000000, -25.000000);
	PlayerTextDrawSetOutline(playerid, SPEEDO_FUEL[playerid], 1);
	PlayerTextDrawSetShadow(playerid, SPEEDO_FUEL[playerid], 0);
	PlayerTextDrawAlignment(playerid, SPEEDO_FUEL[playerid], 1);
	PlayerTextDrawColor(playerid, SPEEDO_FUEL[playerid], 9109759);
	PlayerTextDrawBackgroundColor(playerid, SPEEDO_FUEL[playerid], 255);
	PlayerTextDrawBoxColor(playerid, SPEEDO_FUEL[playerid], 50);
	PlayerTextDrawUseBox(playerid, SPEEDO_FUEL[playerid], 1);
	PlayerTextDrawSetProportional(playerid, SPEEDO_FUEL[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, SPEEDO_FUEL[playerid], 0);

	SPEEDO_SPEED[playerid] = CreatePlayerTextDraw(playerid, 124.000000, 369.000000, "400");
	PlayerTextDrawFont(playerid, SPEEDO_SPEED[playerid], 1);
	PlayerTextDrawLetterSize(playerid, SPEEDO_SPEED[playerid], 0.158333, 1.200000);
	PlayerTextDrawTextSize(playerid, SPEEDO_SPEED[playerid], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SPEEDO_SPEED[playerid], 0);
	PlayerTextDrawSetShadow(playerid, SPEEDO_SPEED[playerid], 0);
	PlayerTextDrawAlignment(playerid, SPEEDO_SPEED[playerid], 1);
	PlayerTextDrawColor(playerid, SPEEDO_SPEED[playerid], -1);
	PlayerTextDrawBackgroundColor(playerid, SPEEDO_SPEED[playerid], 255);
	PlayerTextDrawBoxColor(playerid, SPEEDO_SPEED[playerid], 50);
	PlayerTextDrawUseBox(playerid, SPEEDO_SPEED[playerid], 0);
	PlayerTextDrawSetProportional(playerid, SPEEDO_SPEED[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, SPEEDO_SPEED[playerid], 0);

	SPEEDO_LOCATION[playerid] = CreatePlayerTextDraw(playerid, 121.000000, 402.000000, "BARAT DAYA I LAS COLINAS");
	PlayerTextDrawFont(playerid, SPEEDO_LOCATION[playerid], 1);
	PlayerTextDrawLetterSize(playerid, SPEEDO_LOCATION[playerid], 0.095833, 0.650000);
	PlayerTextDrawTextSize(playerid, SPEEDO_LOCATION[playerid], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, SPEEDO_LOCATION[playerid], 0);
	PlayerTextDrawSetShadow(playerid, SPEEDO_LOCATION[playerid], 0);
	PlayerTextDrawAlignment(playerid, SPEEDO_LOCATION[playerid], 1);
	PlayerTextDrawColor(playerid, SPEEDO_LOCATION[playerid], -1);
	PlayerTextDrawBackgroundColor(playerid, SPEEDO_LOCATION[playerid], 255);
	PlayerTextDrawBoxColor(playerid, SPEEDO_LOCATION[playerid], 50);
	PlayerTextDrawUseBox(playerid, SPEEDO_LOCATION[playerid], 0);
	PlayerTextDrawSetProportional(playerid, SPEEDO_LOCATION[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, SPEEDO_LOCATION[playerid], 0);

	PlayerTextdraws[playerid][textdraw_petunjuk] = CreatePlayerTextDraw(playerid, 302.000, 425.000, "Devin Mutteki");
	PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], 0.170, 0.899);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], 150);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_petunjuk], 1);

	Nameacceptcall[playerid][0] = CreatePlayerTextDraw(playerid, 539.000, 206.000, "10:10:10");
	PlayerTextDrawLetterSize(playerid, Nameacceptcall[playerid][0], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, Nameacceptcall[playerid][0], 1);
	PlayerTextDrawColor(playerid, Nameacceptcall[playerid][0], -1);
	PlayerTextDrawSetShadow(playerid, Nameacceptcall[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, Nameacceptcall[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, Nameacceptcall[playerid][0], 150);
	PlayerTextDrawFont(playerid, Nameacceptcall[playerid][0], 1);
	PlayerTextDrawSetProportional(playerid, Nameacceptcall[playerid][0], 1);

	Nameacceptcall[playerid][1] = CreatePlayerTextDraw(playerid, 530.000, 197.000, "Devin_Mutteki");
	PlayerTextDrawLetterSize(playerid, Nameacceptcall[playerid][1], 0.159, 1.098);
	PlayerTextDrawAlignment(playerid, Nameacceptcall[playerid][1], 1);
	PlayerTextDrawColor(playerid, Nameacceptcall[playerid][1], -1);
	PlayerTextDrawSetShadow(playerid, Nameacceptcall[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, Nameacceptcall[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, Nameacceptcall[playerid][1], 150);
	PlayerTextDrawFont(playerid, Nameacceptcall[playerid][1], 1);
	PlayerTextDrawSetProportional(playerid, Nameacceptcall[playerid][1], 1);

	//--------------------------------- KILL FLASH 1 KUNING --------------------------------------

    KILLFLASHKUNING[playerid][0] = CreatePlayerTextDraw(playerid, -1.000, 1.000, "_");
    PlayerTextDrawLetterSize(playerid, KILLFLASHKUNING[playerid][0], 0.300, 49.700);
    PlayerTextDrawAlignment(playerid, KILLFLASHKUNING[playerid][0], 1);
    PlayerTextDrawColor(playerid, KILLFLASHKUNING[playerid][0], -65281);
    PlayerTextDrawUseBox(playerid, KILLFLASHKUNING[playerid][0], 1);
    PlayerTextDrawBoxColor(playerid, KILLFLASHKUNING[playerid][0], -65436);
    PlayerTextDrawSetShadow(playerid, KILLFLASHKUNING[playerid][0], 1);
    PlayerTextDrawSetOutline(playerid, KILLFLASHKUNING[playerid][0], 1);
    PlayerTextDrawBackgroundColor(playerid, KILLFLASHKUNING[playerid][0], -65281);
    PlayerTextDrawFont(playerid, KILLFLASHKUNING[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, KILLFLASHKUNING[playerid][0], 1);

    //--------------------------------- KILL FLASH 2 PINK --------------------------------------

    KILLFLASHPINK[playerid][0] = CreatePlayerTextDraw(playerid, -1.000, 1.000, "_");
    PlayerTextDrawLetterSize(playerid, KILLFLASHPINK[playerid][0], 0.300, 49.700);
    PlayerTextDrawAlignment(playerid, KILLFLASHPINK[playerid][0], 1);
    PlayerTextDrawColor(playerid, KILLFLASHPINK[playerid][0], -65281);
    PlayerTextDrawUseBox(playerid, KILLFLASHPINK[playerid][0], 1);
    PlayerTextDrawBoxColor(playerid, KILLFLASHPINK[playerid][0], -613379228);
    PlayerTextDrawSetShadow(playerid, KILLFLASHPINK[playerid][0], 1);
    PlayerTextDrawSetOutline(playerid, KILLFLASHPINK[playerid][0], 1);
    PlayerTextDrawBackgroundColor(playerid, KILLFLASHPINK[playerid][0], -65281);
    PlayerTextDrawFont(playerid, KILLFLASHPINK[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, KILLFLASHPINK[playerid][0], 1);

    //--------------------------------- KILL FLASH 3 BIRU --------------------------------------

    KILLFLASHBIRU[playerid][0] = CreatePlayerTextDraw(playerid, -1.000, 1.000, "_");
    PlayerTextDrawLetterSize(playerid, KILLFLASHBIRU[playerid][0], 0.300, 49.700);
    PlayerTextDrawAlignment(playerid, KILLFLASHBIRU[playerid][0], 1);
    PlayerTextDrawColor(playerid, KILLFLASHBIRU[playerid][0], -65281);
    PlayerTextDrawUseBox(playerid, KILLFLASHBIRU[playerid][0], 1);
    PlayerTextDrawBoxColor(playerid, KILLFLASHBIRU[playerid][0], 462487396);
    PlayerTextDrawSetShadow(playerid, KILLFLASHBIRU[playerid][0], 1);
    PlayerTextDrawSetOutline(playerid, KILLFLASHBIRU[playerid][0], 1);
    PlayerTextDrawBackgroundColor(playerid, KILLFLASHBIRU[playerid][0], -65281);
    PlayerTextDrawFont(playerid, KILLFLASHBIRU[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, KILLFLASHBIRU[playerid][0], 1);

    //--------------------------------- KILL FLASH 4 MERAH --------------------------------------

    KILLFLASHMERAH[playerid][0] = CreatePlayerTextDraw(playerid, -1.000, 1.000, "_");
    PlayerTextDrawLetterSize(playerid, KILLFLASHMERAH[playerid][0], 0.300, 49.700);
    PlayerTextDrawAlignment(playerid, KILLFLASHMERAH[playerid][0], 1);
    PlayerTextDrawColor(playerid, KILLFLASHMERAH[playerid][0], -65281);
    PlayerTextDrawUseBox(playerid, KILLFLASHMERAH[playerid][0], 1);
    PlayerTextDrawBoxColor(playerid, KILLFLASHMERAH[playerid][0], -12255132);
    PlayerTextDrawSetShadow(playerid, KILLFLASHMERAH[playerid][0], 1);
    PlayerTextDrawSetOutline(playerid, KILLFLASHMERAH[playerid][0], 1);
    PlayerTextDrawBackgroundColor(playerid, KILLFLASHMERAH[playerid][0], -65281);
    PlayerTextDrawFont(playerid, KILLFLASHMERAH[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, KILLFLASHMERAH[playerid][0], 1);

	//---------------------------------- KILL FLASH REGENCY FFA FIVEM -----------------------------------

    KILLFLASH[playerid][0] = CreatePlayerTextDraw(playerid, -1.000, 1.000, "_");
    PlayerTextDrawLetterSize(playerid, KILLFLASH[playerid][0], 0.300, 49.700);
    PlayerTextDrawAlignment(playerid, KILLFLASH[playerid][0], 1);
    PlayerTextDrawColor(playerid, KILLFLASH[playerid][0], 12582911);
    PlayerTextDrawUseBox(playerid, KILLFLASH[playerid][0], 1);
    PlayerTextDrawBoxColor(playerid, KILLFLASH[playerid][0], -1724724164);
    PlayerTextDrawSetShadow(playerid, KILLFLASH[playerid][0], 1);
    PlayerTextDrawSetOutline(playerid, KILLFLASH[playerid][0], 1);
    PlayerTextDrawBackgroundColor(playerid, KILLFLASH[playerid][0], 512819199);
    PlayerTextDrawFont(playerid, KILLFLASH[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, KILLFLASH[playerid][0], 1);

    COPYRIGHTTDd[playerid][0] = CreatePlayerTextDraw(playerid, 22.000000, 3.000000, "FPS_:_75");
    PlayerTextDrawFont(playerid, COPYRIGHTTDd[playerid][0], 1);
    PlayerTextDrawLetterSize(playerid, COPYRIGHTTDd[playerid][0], 0.141665, 0.850000);
    PlayerTextDrawTextSize(playerid, COPYRIGHTTDd[playerid][0], 400.000000, 17.000000);
    PlayerTextDrawSetOutline(playerid, COPYRIGHTTDd[playerid][0], 0);
    PlayerTextDrawSetShadow(playerid, COPYRIGHTTDd[playerid][0], 0);
    PlayerTextDrawAlignment(playerid, COPYRIGHTTDd[playerid][0], 2);
    PlayerTextDrawColor(playerid, COPYRIGHTTDd[playerid][0], -1);
    PlayerTextDrawBackgroundColor(playerid, COPYRIGHTTDd[playerid][0], 255);
    PlayerTextDrawBoxColor(playerid, COPYRIGHTTDd[playerid][0], 50);
    PlayerTextDrawUseBox(playerid, COPYRIGHTTDd[playerid][0], 0);
    PlayerTextDrawSetProportional(playerid, COPYRIGHTTDd[playerid][0], 1);
    PlayerTextDrawSetSelectable(playerid, COPYRIGHTTDd[playerid][0], 0);

    COPYRIGHTTDd[playerid][1] = CreatePlayerTextDraw(playerid, 69.000000, 3.000000, "PING_:_16MS");
    PlayerTextDrawFont(playerid, COPYRIGHTTDd[playerid][1], 1);
    PlayerTextDrawLetterSize(playerid, COPYRIGHTTDd[playerid][1], 0.141665, 0.850000);
    PlayerTextDrawTextSize(playerid, COPYRIGHTTDd[playerid][1], 400.000000, 17.000000);
    PlayerTextDrawSetOutline(playerid, COPYRIGHTTDd[playerid][1], 0);
    PlayerTextDrawSetShadow(playerid, COPYRIGHTTDd[playerid][1], 0);
    PlayerTextDrawAlignment(playerid, COPYRIGHTTDd[playerid][1], 2);
    PlayerTextDrawColor(playerid, COPYRIGHTTDd[playerid][1], -1);
    PlayerTextDrawBackgroundColor(playerid, COPYRIGHTTDd[playerid][1], 255);
    PlayerTextDrawBoxColor(playerid, COPYRIGHTTDd[playerid][1], 50);
    PlayerTextDrawUseBox(playerid, COPYRIGHTTDd[playerid][1], 0);
    PlayerTextDrawSetProportional(playerid, COPYRIGHTTDd[playerid][1], 1);
    PlayerTextDrawSetSelectable(playerid, COPYRIGHTTDd[playerid][1], 0);

    COPYRIGHTTDd[playerid][2] = CreatePlayerTextDraw(playerid, 116.000000, 3.000000, "PL_:_19.00%");
    PlayerTextDrawFont(playerid, COPYRIGHTTDd[playerid][2], 1);
    PlayerTextDrawLetterSize(playerid, COPYRIGHTTDd[playerid][2], 0.141665, 0.850000);
    PlayerTextDrawTextSize(playerid, COPYRIGHTTDd[playerid][2], 400.000000, 17.000000);
    PlayerTextDrawSetOutline(playerid, COPYRIGHTTDd[playerid][2], 0);
    PlayerTextDrawSetShadow(playerid, COPYRIGHTTDd[playerid][2], 0);
    PlayerTextDrawAlignment(playerid, COPYRIGHTTDd[playerid][2], 2);
    PlayerTextDrawColor(playerid, COPYRIGHTTDd[playerid][2], -1);
    PlayerTextDrawBackgroundColor(playerid, COPYRIGHTTDd[playerid][2], 255);
    PlayerTextDrawBoxColor(playerid, COPYRIGHTTDd[playerid][2], 50);
    PlayerTextDrawUseBox(playerid, COPYRIGHTTDd[playerid][2], 0);
    PlayerTextDrawSetProportional(playerid, COPYRIGHTTDd[playerid][2], 1);
    PlayerTextDrawSetSelectable(playerid, COPYRIGHTTDd[playerid][2], 0);
	#endif

	Pressdv20k[0] = TextDrawCreate(267.000, 420.000, "LD_SPAC:white");
	TextDrawTextSize(Pressdv20k[0], 18.000, 20.000);
	TextDrawAlignment(Pressdv20k[0], 1);
	TextDrawColor(Pressdv20k[0], 67377151);
	TextDrawSetShadow(Pressdv20k[0], 0);
	TextDrawSetOutline(Pressdv20k[0], 0);
	TextDrawBackgroundColor(Pressdv20k[0], 255);
	TextDrawFont(Pressdv20k[0], 4);
	TextDrawSetProportional(Pressdv20k[0], 1);

	Pressdv20k[1] = TextDrawCreate(288.000, 420.000, "LD_SPAC:white");
	TextDrawTextSize(Pressdv20k[1], 64.000, 20.000);
	TextDrawAlignment(Pressdv20k[1], 1);
	TextDrawColor(Pressdv20k[1], 67377151);
	TextDrawSetShadow(Pressdv20k[1], 0);
	TextDrawSetOutline(Pressdv20k[1], 0);
	TextDrawBackgroundColor(Pressdv20k[1], 255);
	TextDrawFont(Pressdv20k[1], 4);
	TextDrawSetProportional(Pressdv20k[1], 1);

	Pressdv20k[2] = TextDrawCreate(290.000, 422.000, "LD_BEAT:chit");
	TextDrawTextSize(Pressdv20k[2], 5.000, 5.000);
	TextDrawAlignment(Pressdv20k[2], 1);
	TextDrawColor(Pressdv20k[2], 1392487423);
	TextDrawSetShadow(Pressdv20k[2], 0);
	TextDrawSetOutline(Pressdv20k[2], 0);
	TextDrawBackgroundColor(Pressdv20k[2], 255);
	TextDrawFont(Pressdv20k[2], 4);
	TextDrawSetProportional(Pressdv20k[2], 1);

	Pressdv20k[3] = TextDrawCreate(268.000, 422.000, "LD_SPAC:white");
	TextDrawTextSize(Pressdv20k[3], 1.000, 16.000);
	TextDrawAlignment(Pressdv20k[3], 1);
	TextDrawColor(Pressdv20k[3], 1392487423);
	TextDrawSetShadow(Pressdv20k[3], 0);
	TextDrawSetOutline(Pressdv20k[3], 0);
	TextDrawBackgroundColor(Pressdv20k[3], 255);
	TextDrawFont(Pressdv20k[3], 4);
	TextDrawSetProportional(Pressdv20k[3], 1);

	Pressdv20k[4] = TextDrawCreate(283.000, 422.000, "LD_SPAC:white");
	TextDrawTextSize(Pressdv20k[4], 1.000, 16.000);
	TextDrawAlignment(Pressdv20k[4], 1);
	TextDrawColor(Pressdv20k[4], 1392487423);
	TextDrawSetShadow(Pressdv20k[4], 0);
	TextDrawSetOutline(Pressdv20k[4], 0);
	TextDrawBackgroundColor(Pressdv20k[4], 255);
	TextDrawFont(Pressdv20k[4], 4);
	TextDrawSetProportional(Pressdv20k[4], 1);

	Pressdv20k[5] = TextDrawCreate(269.000, 422.000, "LD_SPAC:white");
	TextDrawTextSize(Pressdv20k[5], 14.000, 1.000);
	TextDrawAlignment(Pressdv20k[5], 1);
	TextDrawColor(Pressdv20k[5], 1392487423);
	TextDrawSetShadow(Pressdv20k[5], 0);
	TextDrawSetOutline(Pressdv20k[5], 0);
	TextDrawBackgroundColor(Pressdv20k[5], 255);
	TextDrawFont(Pressdv20k[5], 4);
	TextDrawSetProportional(Pressdv20k[5], 1);

	Pressdv20k[6] = TextDrawCreate(269.000, 437.000, "LD_SPAC:white");
	TextDrawTextSize(Pressdv20k[6], 14.000, 1.000);
	TextDrawAlignment(Pressdv20k[6], 1);
	TextDrawColor(Pressdv20k[6], 1392487423);
	TextDrawSetShadow(Pressdv20k[6], 0);
	TextDrawSetOutline(Pressdv20k[6], 0);
	TextDrawBackgroundColor(Pressdv20k[6], 255);
	TextDrawFont(Pressdv20k[6], 4);
	TextDrawSetProportional(Pressdv20k[6], 1);

	Pressdv20k[7] = TextDrawCreate(273.000, 423.000, "Y");
	TextDrawLetterSize(Pressdv20k[7], 0.300, 1.500);
	TextDrawAlignment(Pressdv20k[7], 1);
	TextDrawColor(Pressdv20k[7], 1392487423);
	TextDrawSetShadow(Pressdv20k[7], 1);
	TextDrawSetOutline(Pressdv20k[7], 0);
	TextDrawBackgroundColor(Pressdv20k[7], 150);
	TextDrawFont(Pressdv20k[7], 1);
	TextDrawSetProportional(Pressdv20k[7], 1);

	Pressdv20k[8] = TextDrawCreate(266.000, 336.000, "-");
	TextDrawLetterSize(Pressdv20k[8], 1.828, 16.600);
	TextDrawAlignment(Pressdv20k[8], 1);
	TextDrawColor(Pressdv20k[8], 1392487228);
	TextDrawSetShadow(Pressdv20k[8], 0);
	TextDrawSetOutline(Pressdv20k[8], 0);
	TextDrawBackgroundColor(Pressdv20k[8], 150);
	TextDrawFont(Pressdv20k[8], 1);
	TextDrawSetProportional(Pressdv20k[8], 1);

	Pressdv20k[9] = TextDrawCreate(282.000, 334.000, "-");
	TextDrawLetterSize(Pressdv20k[9], 7.059, 16.799);
	TextDrawAlignment(Pressdv20k[9], 1);
	TextDrawColor(Pressdv20k[9], 1392487228);
	TextDrawSetShadow(Pressdv20k[9], 0);
	TextDrawSetOutline(Pressdv20k[9], 0);
	TextDrawBackgroundColor(Pressdv20k[9], 150);
	TextDrawFont(Pressdv20k[9], 1);
	TextDrawSetProportional(Pressdv20k[9], 1);



	//LOGINTDBYDV20K
	/*PlayerTextdraws[playerid][Devin_Td][0] = CreatePlayerTextDraw(playerid, 0.000, -2.000, "_");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][0], 696.000, 487.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][0], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][0], 255);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][0], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][0], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][0], 85);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][0], 5);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][0], 0);
	PlayerTextDrawSetPreviewModel(playerid, PlayerTextdraws[playerid][Devin_Td][0], 868);
	PlayerTextDrawSetPreviewRot(playerid, PlayerTextdraws[playerid][Devin_Td][0], 0.000, 0.000, 0.000, 0.097);
	PlayerTextDrawSetPreviewVehCol(playerid, PlayerTextdraws[playerid][Devin_Td][0], 0, 0);

	PlayerTextdraws[playerid][Devin_Td][1] = CreatePlayerTextDraw(playerid, 179.000, -32.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][1], 2.000, 302.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][1], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][1], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][1], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][1], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][1], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][1], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][1], 1);

	PlayerTextdraws[playerid][Devin_Td][2] = CreatePlayerTextDraw(playerid, 22.000, -32.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][2], 2.000, 302.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][2], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][2], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][2], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][2], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][2], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][2], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][2], 1);

	PlayerTextdraws[playerid][Devin_Td][3] = CreatePlayerTextDraw(playerid, 142.000, -113.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][3], 2.000, 302.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][3], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][3], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][3], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][3], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][3], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][3], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][3], 1);

	PlayerTextdraws[playerid][Devin_Td][4] = CreatePlayerTextDraw(playerid, 60.000, -115.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][4], 2.000, 302.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][4], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][4], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][4], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][4], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][4], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][4], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][4], 1);

	PlayerTextdraws[playerid][Devin_Td][5] = CreatePlayerTextDraw(playerid, 60.000, 187.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][5], 82.000, 2.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][5], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][5], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][5], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][5], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][5], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][5], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][5], 1);

	PlayerTextdraws[playerid][Devin_Td][6] = CreatePlayerTextDraw(playerid, 60.000, 227.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][6], 82.000, 2.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][6], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][6], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][6], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][6], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][6], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][6], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][6], 1);

	PlayerTextdraws[playerid][Devin_Td][7] = CreatePlayerTextDraw(playerid, 142.000, 227.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][7], 2.000, 114.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][7], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][7], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][7], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][7], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][7], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][7], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][7], 1);

	PlayerTextdraws[playerid][Devin_Td][8] = CreatePlayerTextDraw(playerid, 298.000, 93.000, "StreetHome");
	PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][Devin_Td][8], 0.409, 2.398);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][8], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][8], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][8], 1);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][8], 1);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][8], 150);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][8], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][8], 1);

	PlayerTextdraws[playerid][Devin_Td][9] = CreatePlayerTextDraw(playerid, 58.000, 227.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][9], 2.000, 165.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][9], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][9], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][9], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][9], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][9], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][9], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][9], 1);

	PlayerTextdraws[playerid][Devin_Td][10] = CreatePlayerTextDraw(playerid, 213.000, 230.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][10], 2.000, 165.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][10], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][10], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][10], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][10], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][10], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][10], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][10], 1);

	PlayerTextdraws[playerid][Devin_Td][11] = CreatePlayerTextDraw(playerid, 421.000, 230.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][11], 2.000, 165.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][11], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][11], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][11], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][11], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][11], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][11], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][11], 1);

	PlayerTextdraws[playerid][Devin_Td][12] = CreatePlayerTextDraw(playerid, 422.000, -106.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][12], 2.000, 165.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][12], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][12], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][12], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][12], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][12], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][12], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][12], 1);

	PlayerTextdraws[playerid][Devin_Td][13] = CreatePlayerTextDraw(playerid, 422.000, 59.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][13], 274.000, 2.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][13], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][13], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][13], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][13], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][13], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][13], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][13], 1);

	PlayerTextdraws[playerid][Devin_Td][14] = CreatePlayerTextDraw(playerid, 496.000, -106.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][14], 2.000, 241.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][14], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][14], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][14], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][14], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][14], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][14], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][14], 1);

	PlayerTextdraws[playerid][Devin_Td][15] = CreatePlayerTextDraw(playerid, 497.000, 133.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][15], 154.000, 2.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][15], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][15], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][15], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][15], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][15], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][15], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][15], 1);

	PlayerTextdraws[playerid][Devin_Td][16] = CreatePlayerTextDraw(playerid, 555.000, 213.000, "LD_PLAN:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][16], 2.000, 136.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][16], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][16], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][16], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][16], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][16], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][16], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][16], 1);

	PlayerTextdraws[playerid][Devin_Td][17] = CreatePlayerTextDraw(playerid, 556.000, 347.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][17], 96.000, 2.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][17], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][17], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][17], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][17], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][17], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][17], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][17], 1);

	PlayerTextdraws[playerid][Devin_Td][18] = CreatePlayerTextDraw(playerid, 555.000, 212.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][18], 96.000, 2.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][18], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][18], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][18], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][18], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][18], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][18], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][18], 1);

	PlayerTextdraws[playerid][Devin_Td][19] = CreatePlayerTextDraw(playerid, 315.000, 116.000, "Roleplay");
	PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][Devin_Td][19], 0.409, 2.398);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][19], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][19], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][19], 1);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][19], 1);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][19], 150);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][19], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][19], 1);

	PlayerTextdraws[playerid][Devin_Td][20] = CreatePlayerTextDraw(playerid, 253.000, 78.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][20], 3.000, 72.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][20], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][20], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][20], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][20], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][20], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][20], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][20], 1);

	PlayerTextdraws[playerid][Devin_Td][21] = CreatePlayerTextDraw(playerid, 288.000, 79.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][22], 3.000, 71.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][21], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][21], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][21], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][21], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][21], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][21], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][21], 1);

	PlayerTextdraws[playerid][Devin_Td][22] = CreatePlayerTextDraw(playerid, 281.000, 79.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][22], 3.000, 30.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][22], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][22], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][22], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][22], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][22], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][22], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][22], 1);

	PlayerTextdraws[playerid][Devin_Td][23] = CreatePlayerTextDraw(playerid, 259.000, 79.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][23], 3.000, 30.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][23], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][23], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][23], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][23], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][23], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][23], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][23], 1);

	PlayerTextdraws[playerid][Devin_Td][24] = CreatePlayerTextDraw(playerid, 259.000, 117.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][24], 3.000, 33.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][24], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][24], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][24], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][24], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][24], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][24], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][24], 1);

	PlayerTextdraws[playerid][Devin_Td][25] = CreatePlayerTextDraw(playerid, 281.000, 118.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][25], 3.000, 32.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][25], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][25], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][25], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][25], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][25], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][25], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][25], 1);

	PlayerTextdraws[playerid][Devin_Td][26] = CreatePlayerTextDraw(playerid, 259.000, 116.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][26], 25.000, 3.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][26], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][26], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][26], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][26], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][26], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][26], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][26], 1);

	PlayerTextdraws[playerid][Devin_Td][27] = CreatePlayerTextDraw(playerid, 259.000, 108.000, "LD_DRV:blkdot");
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][Devin_Td][27], 25.000, 3.000);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][Devin_Td][27], 1);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][Devin_Td][27], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][Devin_Td][27], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][Devin_Td][27], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][Devin_Td][27], 255);
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][Devin_Td][27], 4);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][Devin_Td][27], 1);*/
	

	PlayerTextdraws[playerid][textdraw_damaged] = CreatePlayerTextDraw(playerid, 37.000000, 0.000000, "_");
	PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_damaged], 1);
	PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_damaged], 1.016666, 49.800003);
	PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_damaged], 298.500000, 1205.000000);
	PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_damaged], 1);
	PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_damaged], 0);
	PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_damaged], 2);
	PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_damaged], -1);
	PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_damaged], 255);
	PlayerTextDrawBoxColor(playerid, PlayerTextdraws[playerid][textdraw_damaged], -16777131);
	PlayerTextDrawUseBox(playerid, PlayerTextdraws[playerid][textdraw_damaged], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_damaged], 1);
	PlayerTextDrawSetSelectable(playerid, PlayerTextdraws[playerid][textdraw_damaged], 0);

	//Taxi driver display
    PlayerTextdraws[playerid][textdraw_taxi][0] = CreatePlayerTextDraw(playerid, 22.943038, 232.201629, "box");
    PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 0.000000, 6.532943);
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 142.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], -1);
    PlayerTextDrawUseBox(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 1);
    PlayerTextDrawBoxColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 132);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 1);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_taxi][0], 0);

    PlayerTextdraws[playerid][textdraw_taxi][1] = CreatePlayerTextDraw(playerid, 22.943038, 218.251388, "box");
    PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 0.000000, 1.061944);
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 142.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], -1);
    PlayerTextDrawUseBox(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 1);
    PlayerTextDrawBoxColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 572732415);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 1);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_taxi][1], 0);

    PlayerTextdraws[playerid][textdraw_taxi][2] = CreatePlayerTextDraw(playerid, 37.570774, 218.349929, "TAXI_DRIVER_DISPLAY");
    PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], 0.251533, 1.045833);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], -1094795521);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], 1);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], 1);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], 0);

    PlayerTextdraws[playerid][textdraw_taxi][3] = CreatePlayerTextDraw(playerid, 23.602195, 231.533264, "Total_pendapatan: ~g~$0~n~Penumpang: -");
    PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_taxi][3], 0.251533, 1.045833);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_taxi][3], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][3], -1094795521);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_taxi][3], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_taxi][3], 1);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_taxi][3], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_taxi][3], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_taxi][3], 1);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_taxi][3], 0);
}

timer UnTazer[5000](playerid)
{
	if(!PlayerData[playerid][pTazed])
		return 0;

	TogglePlayerControllable(playerid, 1);
	ClearAnimations(playerid, 1);
	PlayerData[playerid][pTazed] = false;
	return 1;
}

timer KickTimer[200](playerid)
{
    if(PlayerData[playerid][pKicked]) {
        return Kick(playerid);
    }
    return 0;
}

stock GetVehicleInfo(vehicleid, infotype, &Float:X, &Float:Y, &Float:Z, &Float:Angle)
{
	new Float:mX, Float:mY, Float:mZ;

	GetVehicleModelInfo(GetVehicleModel(vehicleid), infotype, mX, mY, mZ);//Get the model's offset to the infotype

	Z += mZ;

	X += (mY * floatsin(-Angle, degrees));
	Y += (mY * floatcos(-Angle, degrees));

	Angle += 270.0;
	X += (mX * floatsin(-Angle, degrees));
	Y += (mX * floatcos(-Angle, degrees));
	Angle -= 270.0;
	return 1;
}

Function:Float:DistanceBetweenPoints(Float:x1, Float:y1, Float:z1, Float:x2, Float:y2, Float:z2)
{
	return floatadd(floatadd(floatsqroot(floatpower(floatsub(x1,x2),2)),floatsqroot(floatpower(floatsub(y1,y2),2))),floatsqroot(floatpower(floatsub(z1,z2),2)));
}

stock GetClosestVehicle(playerid)
{
	if(IsPlayerConnected(playerid) && !IsPlayerNPC(playerid))
	{
		new closestVehicle = 0;
		new Float:closestDist;
		new Float:x1,Float:y1,Float:z1;
		GetVehiclePos(1,x1,y1,z1);
		closestDist = GetPlayerDistanceFromPoint(playerid, x1, y1, z1);

		new Float:vx,Float:vy,Float:vz;
		GetVehiclePos(1,vx,vy,vz);
		new Float:px,Float:py,Float:pz;
		GetPlayerPos(playerid,px,py,pz);
		closestDist = DistanceBetweenPoints(vx, vy, vz, px, py, pz);

		//for(new vehicleid = 1, x = GetVehiclePoolSize(); vehicleid <= x; vehicleid++)
		foreach(new vehicleid : Vehicle)
		{
			new Float:tmpDist;
			GetVehiclePos(vehicleid,x1,y1,z1);
			tmpDist = GetPlayerDistanceFromPoint(playerid, x1, y1, z1);

			if(tmpDist < closestDist && GetVehicleVirtualWorld(vehicleid) == GetPlayerVirtualWorld(playerid))
			{
				closestDist = tmpDist;
				closestVehicle = vehicleid;
			}
		}
		return closestVehicle;
	}
	return 0;
}


stock IsBoat(vehicleid)
{
	new ModelID = GetVehicleModel(vehicleid);
	new vehModelArray[10] = {472,473,493,595,484,430,453,452,446,454};

	for(new v = 0; v < 10; v++)
	{
		if(ModelID == vehModelArray[v]) return 1;
	}

	return false;
}

stock SendAdminMessage(color, const str[], {Float,_}:...)
{
	static
	    args,
	    start,
	    end,
	    string[144]
	;
	#emit LOAD.S.pri 8
	#emit STOR.pri args

	if (args > 8)
	{
		#emit ADDR.pri str
		#emit STOR.pri start

	    for (end = start + (args - 8); end > start; end -= 4)
		{
	        #emit LREF.pri end
	        #emit PUSH.pri
		}
		#emit PUSH.S str
		#emit PUSH.C 144
		#emit PUSH.C string

		#emit LOAD.S.pri 8
		#emit ADD.C 4
		#emit PUSH.pri

		#emit SYSREQ.C format
		#emit LCTRL 5
		#emit SCTRL 4

        foreach (new i : Player) if(PlayerData[i][pSpawned])
		{
			if (AccountData[i][pAdmin] >= 1)
			{
  				SendClientMessage(i, color, string);
			}
		}
		return 1;
	}
	foreach (new i : Player) if(PlayerData[i][pSpawned])
	{
		if (AccountData[i][pAdmin] >= 1)
		{
			SendClientMessage(i, color, str);
		}
	}

	#if defined DISCORD
	//dcc_SendChannelMessage(//dcc_Channel://dcc_FindChannelById("1275438138851983471"), sprintf("```[%s] - (( AdmMsg )) %s```", str));
	#endif
	return 1;
}

stock SendAdminDutyMessage(color, const str[], {Float,_}:...)
{
	static
	    args,
	    start,
	    end,
	    string[144]
	;
	#emit LOAD.S.pri 8
	#emit STOR.pri args

	if (args > 8)
	{
		#emit ADDR.pri str
		#emit STOR.pri start

	    for (end = start + (args - 8); end > start; end -= 4)
		{
	        #emit LREF.pri end
	        #emit PUSH.pri
		}
		#emit PUSH.S str
		#emit PUSH.C 144
		#emit PUSH.C string

		#emit LOAD.S.pri 8
		#emit ADD.C 4
		#emit PUSH.pri

		#emit SYSREQ.C format
		#emit LCTRL 5
		#emit SCTRL 4

        foreach (new i : Player) if(PlayerData[i][pSpawned] && AccountData[i][pAdminDuty])
		{
			if (AccountData[i][pAdmin] >= 1)
			{
  				SendClientMessage(i, color, string);
			}
		}
		return 1;
	}
	foreach (new i : Player) if(PlayerData[i][pSpawned])
	{
		if (AccountData[i][pAdmin] >= 1 && AccountData[i][pAdminDuty])
		{
			SendClientMessage(i, color, str);
		}
	}
	#if defined DISCORD
	//dcc_SendChannelMessage(//dcc_Channel://dcc_FindChannelById("1275438138851983471"), sprintf("```[%s] - (( AdmMsg )) %s```", str));
	#endif
	return 1;
}

stock GetHoodStatus(vehicleid)
{
	static
	engine,
	lights,
	alarm,
	doors,
	bonnet,
	boot,
	objective;

	GetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);

	if(bonnet != 1)
		return 0;

	return 1;
}

IsValidRoleplayName(const name[]) {
    if(!name[0] || strfind(name, "_") == -1)
        return 0;

    else for (new i = 0, len = strlen(name); i != len; i ++) {
    if((i == 0) && (name[i] < 'A' || name[i] > 'Z'))
            return 0;

        else if((i != 0 && i < len  && name[i] == '_') && (name[i + 1] < 'A' || name[i + 1] > 'Z'))
            return 0;

        else if((name[i] < 'A' || name[i] > 'Z') && (name[i] < 'a' || name[i] > 'z') && name[i] != '_' && name[i] != '.')
            return 0;
    }
    return 1;
}


PlayerPlaySoundEx(playerid, sound, forall = 0)
{
    new
        Float:x,
        Float:y,
        Float:z;

    GetPlayerPos(playerid, x, y, z);

    if(forall) return PlayerPlaySound(playerid, sound, x, y, z);

    foreach (new i : Player) if(IsPlayerInRangeOfPoint(i, 20.0, x, y, z)) {
        PlayerPlaySound(i, sound, x, y, z);
    }
    return 1;
}

Ask_GetCount(playerid) {
    new count = 0;

    for (new i = 0; i < MAX_ASK; i++) if (AskData[i][askExists] && AskData[i][askPlayer] == playerid) {
        count++;
    }
    return count;
}

Ask_Count() {
    new count = 0;

    for (new i = 0; i != MAX_ASK; i ++) if(AskData[i][askExists]) {
        count++;
    }
    return count;
}

Ask_Clear(playerid) {
    for (new i = 0; i < MAX_ASK; i++) if (AskData[i][askExists] && AskData[i][askPlayer] == playerid) {
        Ask_Remove(i);
    }
    return 1;
}

Ask_Add(playerid, const text[])
{
    for (new i = 0; i != MAX_ASK; i ++)
    {
        if(!AskData[i][askExists])
        {
            AskData[i][askExists] = true;
            AskData[i][askPlayer] = playerid;

            strpack(AskData[i][askQuestion], text, 128 char);
            return i;
        }
    }
    return -1;
}

Ask_Remove(askid)
{
    if(askid != -1 && AskData[askid][askExists])
    {
        AskData[askid][askExists] = false;
        AskData[askid][askPlayer] = INVALID_PLAYER_ID;
    }
    return 1;
}

/*Business_GetCount(playerid)
{
	new
		count = 0;

	for (new i = 0; i != MAX_BUSINESSES; i ++)
	{
		if (BusinessData[i][bizExists] && Business_IsOwner(playerid, i))
   		{
   		    count++;
		}
	}
	return count;
}*/

stock PlayerText:ShowPlayerBox(playerid, color)
{
	new
	    PlayerText:textid;

    textid = CreatePlayerTextDraw(playerid, 0.000000, 0.000000, "_");
	PlayerTextDrawFont(playerid, textid, 1);
	PlayerTextDrawLetterSize(playerid, textid, 0.500000, 50.000000);
	PlayerTextDrawColor(playerid, textid, -1);
	PlayerTextDrawUseBox(playerid, textid, 1);
	PlayerTextDrawBoxColor(playerid, textid, color);
	PlayerTextDrawTextSize(playerid, textid, 640.000000, 30.000000);
	PlayerTextDrawShow(playerid, textid);
	return textid;
}

stock GetAvailableSeat(vehicleid, start = 1)
{
    new seats = GetVehicleMaxSeats(vehicleid);

    for (new i = start; i < seats; i ++) if(!IsVehicleSeatUsed(vehicleid, i)) {
        return i;
    }
    return -1;
}

static IsVehicleSeatUsed(vehicleid, seat)
{
    foreach (new i : Player) if(IsPlayerInVehicle(i, vehicleid) && GetPlayerVehicleSeat(i) == seat) {
        return 1;
    }
    return 0;
}

StopDragging(playerid)
{
	if (PlayerData[playerid][pDragged])
	{
	    PlayerData[playerid][pDragged] = 0;
		PlayerData[playerid][pDraggedBy] = INVALID_PLAYER_ID;
		KillTimer(PlayerData[playerid][pDragTimer]);
	}
	return 1;
}

stock GetVehicleFromBehind(vehicleid)
{
	static
	    Float:fCoords[7];

	GetVehiclePos(vehicleid, fCoords[0], fCoords[1], fCoords[2]);
	GetVehicleZAngle(vehicleid, fCoords[3]);

	foreach(new i : Vehicle) if (i != vehicleid && GetVehiclePos(i, fCoords[4], fCoords[5], fCoords[6]))
	{
		if (floatabs(fCoords[0] - fCoords[4]) < 6 && floatabs(fCoords[1] - fCoords[5]) < 6 && floatabs(fCoords[2] - fCoords[6]) < 6)
			return i;
	}
	return INVALID_VEHICLE_ID;
}

Function:UnfreezePlayer(playerid)
{
	PlayerData[playerid][pFreeze] = 0;
	TogglePlayerControllable(playerid, 1);
	return 1;
}


Entrance_UpdateRecentTeleport(playerid)
{
    if (!IsPlayerConnected(playerid))
    {
        return 0;
    }

    PlayerData[playerid][pEntranceTick] = gettime();
    return 1;
}

bool:Entrance_HasRecentTeleport(playerid, seconds = ENTRANCE_RECENT_TELEPORTED)
{
    if (!IsPlayerConnected(playerid))
    {
        return true;
    }

    return ((gettime() - PlayerData[playerid][pEntranceTick]) < seconds);
}

stock SetPlayerToFacePoint(playerid, Float:X, Float:Y)
{
	if(!IsPlayerConnected(playerid)) return false;

	new Float:pX, Float:pY, Float:pZ, Float:ang;
	GetPlayerPos(playerid, pX, pY, pZ);

	if(Y > pY) ang = (-acos((X - pX) / floatsqroot((X - pX)*(X - pX) + (Y - pY)*(Y - pY))) - 90.0);
	else if(Y < pY && X < pX) ang = (acos((X - pX) / floatsqroot((X - pX)*(X - pX) + (Y - pY)*(Y - pY))) - 450.0);
	else if(Y < pY) ang = (acos((X - pX) / floatsqroot((X - pX)*(X - pX) + (Y - pY)*(Y - pY))) - 90.0);

	if(X > pX) ang = (floatabs(floatabs(ang) + 180.0));
	else ang = (floatabs(ang) - 180.0);

	SetPlayerFacingAngle(playerid, ang);
	return false;
}

stock PlayerPlayNearbySound(playerid, soundid)
{
	new Float:plPos[3];
	GetPlayerPos(playerid, plPos[0], plPos[1], plPos[2]);
	foreach(new p: Player)
	{
		if(IsPlayerInRangeOfPoint(p, 5.0, plPos[0], plPos[1], plPos[2]))
		{
			PlayerPlaySound(p, soundid, plPos[0], plPos[1], plPos[2]);
		}
	}
	return 1;
}

stock GetPlayersFirstName(playerid)
{
	new SplitName[2][MAX_PLAYER_NAME];
	sscanf(PlayerData[playerid][pName], "p<_>s[24]s[24]", SplitName[0], SplitName[1]);
	return SplitName[0];
}
stock GetPlayersLastName(playerid)
{
	new SplitName[2][MAX_PLAYER_NAME];
	sscanf(PlayerData[playerid][pName], "p<_>s[24]s[24]", SplitName[0], SplitName[1]);
	return SplitName[1];
}

stock GetWeatherName(weatherid)
{
	new wInfo[32];

	switch(weatherid)
	{
		case 0..6: wInfo = "Very Sunny, Hot";
		case 7: wInfo = "Cloudy, Dull";
		case 8: wInfo = "Rainy, Cloudy, Stormy";
		case 9: wInfo = "Foggy";
		case 10: wInfo = "Very Sunny, Hot";
		case 11: wInfo = "Very Sunny, Extremely Hot";
		case 12: wInfo = "Bright, Part Cloudy";
		case 13..15: wInfo = "Cloudy, Haze, Dull";
		case 16: wInfo = "Very Rainy, Stormy";
		case 17,18: wInfo = "Hot, Bright";
		case 19: wInfo = "Sandstorm";
		case 20: wInfo = "Dark, Cloudy, Slight Fog";
		case 23..26: wInfo = "Cool, Orange Skies";
		case 27: wInfo = "Cool, Dull";
		case 28,29: wInfo = "Clear, Bright";
		case 30,31: wInfo = "Dull, Cold, Cloudy";
		case 32: wInfo = "Slight Fog, Dull";
		case 33: wInfo = "Dark, Cloudy";
		case 34: wInfo = "Bright, Warm";
		case 35: wInfo = "Cloudy, Dark/Dull, Slight Rain";
		case 36,37: wInfo = "Bright, Warm, Slight Cloud";
		case 38: wInfo = "Very Cloudy, Dull";
		case 40,41: wInfo = "Orange, Warm, Slight Cloud";
		case 42: wInfo = "Dark/Dull, Very Foggy";
		case 43: wInfo = "Cold, Dark, Very Cloudy";
		default: wInfo = "<No Weather Info>";
	}

	return wInfo;
}

stock PreloadAnimations(playerid)
{
	for (new i = 0; i < sizeof(g_aPreloadLibs); i ++) {
	    ApplyAnimation(playerid, g_aPreloadLibs[i], "null", 4.0, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

stock MySQLFetchInt(sqlid, sqlvalname[], &sqlresult, table[])
{
	new query[500];
	mysql_format(g_SQL, query, sizeof(query), "SELECT %s FROM %s WHERE id = %i LIMIT 1", sqlvalname, table, sqlid);
	new Cache:result = mysql_query(g_SQL, query);

	if(cache_num_rows() > 0) sqlresult = cache_get_value_name_int(0, sqlvalname);

	cache_delete(result);
	return true;
}

stock MySQLUpdateUCPInt(sqlid, sqlvalname[], sqlupdateint, table[])
{
	new query[800];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE %s SET %s = %i WHERE ID = %i", table, sqlvalname, sqlupdateint, sqlid);
	mysql_tquery(g_SQL, query);
	return 1;
}

stock MySQLUpdateVehicleInt(sqlid, sqlvalname[], sqlupdateint, table[])
{
	new query[800];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE %s SET %s = %i WHERE vehID = %i", table, sqlvalname, sqlupdateint, sqlid);
	mysql_tquery(g_SQL, query);
	return 1;
}

stock MySQLUpdateInt(sqlid, sqlvalname[], sqlupdateint, table[])
{
	new query[800];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE %s SET %s = %i WHERE pID = %i", table, sqlvalname, sqlupdateint, sqlid);
	mysql_tquery(g_SQL, query);
	return 1;
}
stock MySQLUpdateFloat(sqlid, sqlvalname[], Float:sqlupdatenum, table[])
{
	new query[800];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE %s SET %s = %f WHERE pID = %i", table, sqlvalname, sqlupdatenum, sqlid);
	mysql_tquery(g_SQL, query);
	return 1;
}
stock MySQLUpdateString(sqlid, sqlvalname[], sqlupdatestr[], table[])
{
	new query[800];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE %s SET %s = '%e' WHERE pID = %i", table, sqlvalname, sqlupdatestr, sqlid);
	mysql_tquery(g_SQL, query);
	return 1;
}

stock GetSQLName(id)
{
	new returnSQLName[MAX_PLAYER_NAME] = "Unknown", mquery[200];

	mysql_format(g_SQL, mquery, sizeof(mquery), "SELECT Username FROM users WHERE pID = %i LIMIT 1", id);
	new Cache:result = mysql_query(g_SQL, mquery);

	if(cache_num_rows() > 0) cache_get_value_name(0, "Username", returnSQLName);
	cache_delete(result);
	return returnSQLName;
}

stock ShowDamagedTextdraw(playerid)
{
	return PlayerTextDrawShow(playerid, PlayerTextdraws[playerid][textdraw_damaged]);
}

Function:HideDamageTextdraw(playerid)
{
	return PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_damaged]);
}

SQL_ReturnEscaped(const string[])
{
    new
        entry[256];

    mysql_escape_string(string, entry, sizeof(entry));
    return entry;
}

ConvertToMinutesv2(time)
{
    // http://forum.sa-mp.com/showpost.php?p=3223897&postcount=11
    new string[64];//-2000000000:00 could happen, so make the string 15 chars to avoid any errors
    format(string, sizeof(string), "%01d Menit %01d Detik", time / 60, time % 60);
    return string;
}

ConvertTimestamp(Timestamp:timestamp, bool:date = true)
{
    new output[256];

    if(date) TimeFormat(timestamp + Timestamp:UTC_07, "%a %d %b %Y, %T", output);
    else TimeFormat(timestamp + Timestamp:UTC_07, "%T", output);

    return output;
}

RemainingTimelapse(time)
{
	new currentTime = time - gettime();
    new days = currentTime / 86400;
    new hours = (currentTime % 86400) / 3600;
    new minutes = (currentTime % 3600) / 60;

	new shstr[258];
	format(shstr, sizeof(shstr), "%d Hari %d Jam %d Menit", days, hours, minutes);
	return shstr;
}

stock GetPlayerWeaponEx(playerid)
{
    new weaponid = GetPlayerWeapon(playerid);

    if(1 <= weaponid <= 46 && PlayerData[playerid][pGuns][g_aWeaponSlots[weaponid]] == weaponid)
        return weaponid;

    return 0;
}

stock GetPlayerAmmoEx(playerid)
{
	new weaponid = GetPlayerWeapon(playerid);
	new ammo = PlayerData[playerid][pAmmo][g_aWeaponSlots[weaponid]];
	if(1 <= weaponid <= 46 && PlayerData[playerid][pGuns][g_aWeaponSlots[weaponid]] == weaponid)
	{
		if(PlayerData[playerid][pGuns][g_aWeaponSlots[weaponid]] != 0 && PlayerData[playerid][pAmmo][g_aWeaponSlots[weaponid]] > 0)
		{
			return ammo;
		}
	}
	return 0;
}

stock Log_Write(const path[], const str[], {Float,_}:...)
{
    static
        args,
        start,
        end,
        File:file,
        string[1024]
    ;
    if((start = strfind(path, "/")) != -1) {
        strmid(string, path, 0, start + 1);

        if(!fexist(string))
            return printf("** Warning: Directory \"%s\" doesn't exist.", string);
    }
    #emit LOAD.S.pri 8
    #emit STOR.pri args

    file = fopen(path, io_append);

    if(!file)
        return 0;

    if(args > 8)
    {
        #emit ADDR.pri str
        #emit STOR.pri start

        for (end = start + (args - 8); end > start; end -= 4)
        {
            #emit LREF.pri end
            #emit PUSH.pri
        }
        #emit PUSH.S str
        #emit PUSH.C 1024
        #emit PUSH.C string
        #emit PUSH.C args
        #emit SYSREQ.C format

        fwrite(file, string);
        fwrite(file, "\r\n");
        fclose(file);

        #emit LCTRL 5
        #emit SCTRL 4
        #emit RETN
    }
    fwrite(file, str);
    fwrite(file, "\r\n");
    fclose(file);

    return 1;
}


Function:MakanPizza(playerid)
{
	SetPlayerHunger(playerid, PlayerData[playerid][pHunger] + 50);
	Inventory_Remove(playerid, "Nasi Goreng");
	Inventory_Add(playerid, "Sampah", 2677);
    SendSuksesTD(playerid, sprintf("Nasi Goreng telah habis di makan"));

	if(IsPlayerAttachedObjectSlotUsed(playerid, WEAPON_SLOT)) RemovePlayerAttachedObject(playerid, WEAPON_SLOT);
	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:MakanHotdog(playerid)
{
   	SetPlayerHunger(playerid, PlayerData[playerid][pHunger] + 15);
    SendSuksesTD(playerid, sprintf("Bubur Pedas telah habis di makan"));
	Inventory_Remove(playerid, "Bubur Pedas");
	Inventory_Add(playerid, "Sampah", 2677);

	if(IsPlayerAttachedObjectSlotUsed(playerid, WEAPON_SLOT)) RemovePlayerAttachedObject(playerid, WEAPON_SLOT);
	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:MakanBurger(playerid)
{
    SetPlayerHunger(playerid, PlayerData[playerid][pHunger] + 25);
    SendSuksesTD(playerid, sprintf("Ayam Goreng telah habis di makan"));
	Inventory_Remove(playerid, "Ayam Goreng");
	Inventory_Add(playerid, "Sampah", 2677);

	if(IsPlayerAttachedObjectSlotUsed(playerid, WEAPON_SLOT)) RemovePlayerAttachedObject(playerid, WEAPON_SLOT);
	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:MinumKopi(playerid)
{
    SetPlayerThirst(playerid, PlayerData[playerid][pHunger] + 20);
    SendSuksesTD(playerid, sprintf("Kopi susu telah di habis di minum"));
	Inventory_Remove(playerid, "Kopi Kenangan");
	Inventory_Add(playerid, "Sampah", 2677);

	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:MinumEs(playerid)
{
    SetPlayerThirst(playerid, PlayerData[playerid][pThirst] + 10);
    SendSuksesTD(playerid, sprintf("Kopi susu telah di habis di minum"));
	Inventory_Remove(playerid, "Es Buah");
	Inventory_Add(playerid, "Sampah", 2677);

	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:UseWater(playerid)
{
    SetPlayerThirst(playerid, PlayerData[playerid][pThirst] + 45);
    SendSuksesTD(playerid, sprintf("Ice tea telah di habis di minum"));
	Inventory_Remove(playerid, "Es teh");
	Inventory_Add(playerid, "Sampah", 2677);

	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:MinumAir(playerid)
{
    SetPlayerThirst(playerid, PlayerData[playerid][pThirst] + 5);
    SendSuksesTD(playerid, sprintf("Mineral Water telah di habis di minum"));
	Inventory_Remove(playerid, "Mineral Water");
	Inventory_Add(playerid, "Sampah", 2677);

	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:pakekmarjun(playerid)
{
    SetPlayerStress(playerid, PlayerData[playerid][pStress] -10.00);
	SetPlayerArmour(playerid, PlayerData[playerid][pArmor] +10.00);
    SendSuksesTD(playerid, sprintf("Marijuana berhasil di gunakan"));
	Inventory_Remove(playerid, "Marijuana");

	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}


Function:UseMilk(playerid)
{
    SetPlayerThirst(playerid, PlayerData[playerid][pThirst] + 14);
    SendSuksesTD(playerid, sprintf("Milk telah di habis di minum"));
	Inventory_Remove(playerid, "Susu");
	Inventory_Add(playerid, "Sampah", 2677);

	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:UseSnack(playerid)
{
    SetPlayerHunger(playerid, PlayerData[playerid][pThirst] + 7);
	SendSuksesTD(playerid, sprintf("Camilan telah di habis di makan"));
	Inventory_Remove(playerid, "Camilan");
	Inventory_Add(playerid, "Sampah", 2677);
	
	if(!IsPlayerAttachedObjectSlotUsed(playerid, WEAPON_SLOT)) RemovePlayerAttachedObject(playerid, WEAPON_SLOT);
	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:UsePizza(playerid)
{
    PlayerData[playerid][pHunger] += 35.0;
	StopPlayerProgressBarTextdraw(playerid);
	Inventory_Add(playerid, "Sampah", 2677);
	Inventory_Remove(playerid, "Bubur Pedas");

	if(!IsPlayerAttachedObjectSlotUsed(playerid, WEAPON_SLOT)) RemovePlayerAttachedObject(playerid, WEAPON_SLOT);
	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

Function:UseBurger(playerid)
{
    PlayerData[playerid][pHunger] += 35.0;
	StopPlayerProgressBarTextdraw(playerid);
	Inventory_Add(playerid, "Sampah", 2677);
	Inventory_Remove(playerid, "Nasi Goreng");

	if(!IsPlayerAttachedObjectSlotUsed(playerid, WEAPON_SLOT)) RemovePlayerAttachedObject(playerid, WEAPON_SLOT);
	if(!IsPlayerInAnyVehicle(playerid)) ClearAnimations(playerid);
}

ReturnIP(playerid)
{
    new ip[16];
    GetPlayerIp(playerid, ip, sizeof(ip));

    return ip;
}

IsAnIP(str[])
{
    if(!str[0] || str[0] == '\1')
        return 0;

    for (new i = 0, l = strlen(str); i != l; i ++)
    {
        if((str[i] < '0' || str[i] > '9') && str[i] != '.')
            return 0;

        if(0 < ((i == 0) ? (strval(str)) : (strval(str[i + 1]))) > 255)
            return 0;
    }
    return 1;
}

stock IsLeapYear(year)
{
	if(year % 4 == 0) return true;
	else return false;
}

stock TimestampToDate(Timestamp, &year, &month, &day, &hour, &minute, &second, HourGMT = 0, MinuteGMT = 0)
{
	new tmp = 2;
	year = 1970;
	month = 1;
	Timestamp -= 172800; // Delete two days from the current timestamp. This is necessary, because the timestamp retrieved using gettime() includes two too many days.
	for(;;)
	{
		if(Timestamp >= 31536000)
		{
			year ++;
			Timestamp -= 31536000;
			tmp ++;
			if(tmp == 4)
			{
				if(Timestamp >= 31622400)
				{
					tmp = 0;
					year ++;
					Timestamp -= 31622400;
				}
				else break;
			}
		}
		else break;
	}
	for(new i = 0; i < 12; i ++)
	{
		if(Timestamp >= MonthTimes[i][2 + IsLeapYear(year)])
		{
			month ++;
			Timestamp -= MonthTimes[i][2 + IsLeapYear(year)];
		}
		else break;
	}
	day = 1 + (Timestamp / 86400);
	Timestamp %= 86400;
	hour = HourGMT + (Timestamp / 3600);
	Timestamp %= 3600;
	minute = MinuteGMT + (Timestamp / 60);
	second = (Timestamp % 60);
	if(minute > 59)
	{
		minute = 0;
		hour ++;
		if(hour > 23)
		{
			hour -= 24;
			day ++;
			if(day > MonthTimes[month][IsLeapYear(year)])
			{
				day = 1;
				month ++;
				if(month > 12)
				{
					month = 1;
					year ++;
				}
			}
		}
	}
	return true;
}
//Global Function Server Side Health
Float:GetHealth(playerid)
{
    return PlayerData[playerid][pHealth]; 
}
Float:GetArmour(playerid)
{
    return PlayerData[playerid][pArmor]; 
}

stock SetArmour(playerid, Float:armour)
{
	if (IsPlayerInEvent(playerid))
    	return 1;
		
    PlayerData[playerid][pArmor] = armour;

    if(PlayerData[playerid][pArmor] > 100)
        PlayerData[playerid][pArmor] = 100;

    else if(PlayerData[playerid][pArmor] <= 0)
        PlayerData[playerid][pArmor] = 0;

	if(PlayerData[playerid][pArmor] > 0)
	{
		if(!IsPlayerAttachedObjectSlotUsed(playerid, 8)) SetPlayerAttachedObject(playerid, 8, 19515, 1, 0.091999, 0.036000, 0.011000, 0.0, 0.0, 0.0,
			1.00, 1.115, 1.00, 0xFF1B1C1B);
	}
	else if(PlayerData[playerid][pArmor] < 1)
	{
		if(IsPlayerAttachedObjectSlotUsed(playerid, 8)) RemovePlayerAttachedObject(playerid, 8);
	}

    SetPlayerArmour(playerid, PlayerData[playerid][pArmor]);

	if(PlayerData[playerid][pSpawned] && PlayerData[playerid][pHudMode] == 0 && !PlayerData[playerid][pTogHUD]) {
		#if defined CIRCLE_HUD
		#else
		//PlayerTextDrawTextSize(playerid, ARMOUR_TD[playerid], GetArmour(playerid) * (32.000000/100), -13.000000);
		//PlayerTextDrawShow(playerid, ARMOUR_TD[playerid]);
		//PlayerTextDrawShow(playerid, HUD_ICONS[playerid][3]);
		#endif
    }
    return 1;
}

stock SetHealth(playerid, Float:health)
{
	if (IsPlayerInEvent(playerid))
    	return 1;

	new Float:max_health;

	if(GetFactionType(playerid) == FACTION_POLICE) max_health = 200.0;
	else max_health = 100.0;
    PlayerData[playerid][pHealth] = health;

	if(health <= 10) SetPlayerWeaponSkill(playerid, NORMAL_SKILL);
	else if(health >= 11 && health <= 30) SetPlayerWeaponSkill(playerid, MEDIUM_SKILL);
	else SetPlayerWeaponSkill(playerid, FULL_SKILL);

    if(PlayerData[playerid][pHealth] > max_health)
    {
       	PlayerData[playerid][pHealth] = max_health;
        SetPlayerHealth(playerid, max_health);
    }
    else if(PlayerData[playerid][pHealth] <= 5)
    {
        /*PlayerData[playerid][pHealth] = 1;
        SetPlayerHealth(playerid, 1);

		SetPlayerInjured(playerid, INVALID_PLAYER_ID, WEAPON_COLLISION);*/
    
		if(!PlayerData[playerid][pDead] && PlayerData[playerid][pInjured])
		{
			CreateCorpse(playerid);

			PlayerData[playerid][pInjured] = false;
			PlayerData[playerid][pDead] = false;
			TogglePlayerControllable(playerid, 1);
			HideDamageTextdraw(playerid);
			ClearAnimations(playerid, 1);
			ShowInjuredTextDraw(playerid, false);
			//ResetWeapons(playerid);
			PlayerData[playerid][pBank] -=500;
			PlayerData[playerid][pThirst] = 50;
			PlayerData[playerid][pHunger] = 50;
			PlayerData[playerid][pStress] = 50;
			SetHealth(playerid, 50);
			SetArmour(playerid, 0);
			TogglePlayerControllable(playerid, 1);
			if(FactionDutyCount(FACTION_MEDIC) < 1)
			{
				new Float:x, Float:y, Float:z;             
				GetPlayerPos(playerid, x, y, z);
				SetPlayerPos(playerid, x, y, z);
				SetCameraBehindPlayer(playerid);
				TogglePlayerControllable(playerid, 1);
				ShowInjuredTextDraw(playerid, false);
				SendServerTD(playerid, sprintf("Kamu dikenakan biaya administrasi rumah sakit sebesar $500 untuk spawn langsung"));
			}
			else
			{
				Inventory_Clear(playerid); 
				SetPlayerPos(playerid, 1994.8215,-1437.8925,13.9574);
				SetPlayerInteriorEx(playerid, 0);
				SetPlayerVirtualWorldEx(playerid, 0);
				SetPlayerFacingAngle(playerid, 268.0941);
				SetCameraBehindPlayer(playerid);
				TogglePlayerControllable(playerid, 1);
				ShowInjuredTextDraw(playerid, false);
				SendServerTD(playerid, sprintf("Kamu dikenakan biaya administrasi rumah sakit sebesar $500"));
			}
		}
		else
		{
			PlayerData[playerid][pHealth] = 1;
			SetPlayerHealth(playerid, 1);

			SetPlayerInjured(playerid, INVALID_PLAYER_ID, WEAPON_COLLISION);
		}
    }
    else
    {
        SetPlayerHealth(playerid, PlayerData[playerid][pHealth]);
    }
	if(PlayerData[playerid][pSpawned] && PlayerData[playerid][pHudMode] == 0 && !PlayerData[playerid][pTogHUD]) {
		#if defined CIRCLE_HUD
		#else
		//PlayerTextDrawTextSize(playerid, HEALTH_TD[playerid], GetHealth(playerid) * (32.000000/100), -13.000000);
		//PlayerTextDrawShow(playerid, HEALTH_TD[playerid]); 
		//PlayerTextDrawShow(playerid, HUD_ICONS[playerid][4]); 
		#endif
    }
    return 1;
}

ReplaceString(text[])
{
    new replace[128];
    format(replace, sizeof(replace), text);

	strreplace(replace, "(e)", "\n");
	strreplace(replace, "(n)", "\n");
    strreplace(replace, "(b)", "{4285f4}");
    strreplace(replace, "(bl)", "{000000}");
    strreplace(replace, "(w)", "{FFFFFF}");
    strreplace(replace, "(r)", "{ea4335}");
    strreplace(replace, "(g)", "{34a853}");
    strreplace(replace, "(y)", "{fbbc05}");
    strreplace(replace, "(p)", "{F88081}");
    return replace;
}

FixText(text[])
{
    new len = strlen(text);
    if(len > 1)
    {
        for (new i = 0; i < len; i++)
        {
            if(text[i] == 92)
            {
                if(text[i+1] == 'n')
                {
                    text[i] = '\n';
                    for (new j = i+1; j < len; j++) text[j] = text[j+1], text[j+1] = 0;
                    continue;
                }
                if(text[i+1] == 't')
                {
                    text[i] = '\t';
                    for (new j = i+1; j < len-1; j++) text[j] = text[j+1], text[j+1] = 0;
                    continue;
                }

                if(text[i+1] == 92)
                {
                    text[i] = 92;
                    for (new j = i+1; j < len-1; j++) text[j] = text[j+1], text[j+1] = 0;
                }
            }
        }
    }
    return 1;
}

stock GetAdminRank(playerid)
{
 	new astring[28];
 	if(AccountData[playerid][pAdmin] == 0) format(astring, sizeof(astring), "Player");
	else if (AccountData[playerid][pAdmin] == 1)format(astring, sizeof(astring), ""GREEN"THE STEWARDS");
	else if (AccountData[playerid][pAdmin] == 2)format(astring, sizeof(astring), ""YELLOW"TRIAL ADMIN");
	else if (AccountData[playerid][pAdmin] == 3)format(astring, sizeof(astring), ""YELLOW"JUNIOR ADMIN");
	else if (AccountData[playerid][pAdmin] == 4)format(astring, sizeof(astring), ""YELLOW"SENIOR ADMIN");
	else if (AccountData[playerid][pAdmin] == 5)format(astring, sizeof(astring), ""RED"HEAD ADMIN");
	else if (AccountData[playerid][pAdmin] == 6)format(astring, sizeof(astring), ""RED"PENGURUS");
	else if (AccountData[playerid][pAdmin] == 7)format(astring, sizeof(astring), ""RED"PENGURUS");
	else if (AccountData[playerid][pAdmin] == 8)format(astring, sizeof(astring), ""RED"MANAGEMENT");
	else if (AccountData[playerid][pAdmin] == 9)format(astring, sizeof(astring), ""LIGHTBLUE"DEVELOPER");
	else format(astring, sizeof(astring), ""LIGHTBLUE"FOUNDER");
	return astring;
}

stock GetAdminRank2(value)
{
 	new astring[28];
 	if(value == 0) format(astring, sizeof(astring), "Player");
	else if (value == 1)format(astring, sizeof(astring), ""GREEN"THE STEWARDS");
	else if (value == 2)format(astring, sizeof(astring), ""YELLOW"TRIAL ADMIN");
	else if (value == 3)format(astring, sizeof(astring), ""YELLOW"JUNIOR ADMIN");
	else if (value == 4)format(astring, sizeof(astring), ""YELLOW"SENIOR ADMIN");
	else if (value == 5)format(astring, sizeof(astring), ""RED"HEAD ADMIN");
	else if (value == 6)format(astring, sizeof(astring), ""RED"PENGURUS");
	else if (value == 7)format(astring, sizeof(astring), ""RED"PENGURUS");
	else if (value == 8)format(astring, sizeof(astring), ""RED"MANAGEMENT");
	else if (value == 9)format(astring, sizeof(astring), ""LIGHTBLUE"DEVELOPER");
	else format(astring, sizeof(astring), ""LIGHTBLUE"FOUNDER");
	return astring;
}

stock MySQLCheckAccount(sqlplayersname[], playerid)
{
	if(IsPlayerNPC(playerid)) return false;
	new mquery[500];

	mysql_format(g_SQL, mquery, sizeof(mquery), "SELECT pID FROM users WHERE Username = '%e' LIMIT 1", sqlplayersname);
	new Cache:result = mysql_query(g_SQL, mquery);

	if(cache_num_rows() > 0)
	{
		new playerID;
		cache_get_value_name_int(0, "pID", playerID);
		cache_delete(result);
		printf("[MySQL] %s(ID %i) Akun terverifikasi  '%s' take SQLID %i.", ReturnName(playerid), playerid, sqlplayersname, playerID);
		return playerID;
	}
	else
	{
		cache_delete(result);
		return false;
	}
}

/*SetCooldown(playerid,type,amount)
{
	cooldowns[playerid][type] = gettime();
	cooldowns_expire[playerid][type] = amount;
}*/

/*HasCooldown(playerid,type)
{
	new diff = (gettime() - cooldowns[playerid][type]);

	if(diff >= cooldowns_expire[playerid][type]) return false;

	return true;
}


GetCooldownLevel(playerid, type)
{
	new diff = (cooldowns_expire[playerid][type] - (gettime() - cooldowns[playerid][type]));

	return diff;
}*/

stock format_cash(amount)
{
	new formatted_amount[20];
	format(formatted_amount, sizeof(formatted_amount), "%i", amount);

	if(amount < 0)
	{
		strdel(formatted_amount, 0, 1);
	}

	new pos = strlen(formatted_amount);

	if(pos > 3)
	{
		strins(formatted_amount, ",", pos-3);
		if(pos > 6)
		{
			strins(formatted_amount, ",", pos-6);
			if(pos > 9)
			{
				strins(formatted_amount, ",", pos-9);
			}
		}
	}

	if(amount < 0)
	{
		strins(formatted_amount, "-", 0);
	}

	return formatted_amount;
}

stock GetScapyardPrice(modelid)
{
	new price;
	switch(modelid)
	{
		case 448, 461..463, 468, 521, 523, 586, 510: price = 250;//motorcycle normal
		case 499, 609, 598, 524, 532, 578, 486, 406, 573, 455, 588, 403, 423, 414, 443, 515, 525: price = 400;//truck
		case 429, 541, 415, 480, 562, 565, 434, 494, 502, 503, 411, 559, 561, 560, 506, 451, 558, 555, 477, 522: price = 2000;//sport vehicle
		case 581, 481, 509: price = 50;//bicycle
		default: price = 250;
	}
	return price;
}

GetVehicleNameByVehicle(vehicleid)
{
    new
        model = GetVehicleModel(vehicleid),
        name[32] = "None";

    if(model < 400 || model > 611)
        return name;

    format(name, sizeof(name), g_arrVehicleNames[model - 400]);
    return name;
}

stock ShowMessage(playerid, caption[], info[], button[])
{
	Dialog_Show(playerid, DIALOG_NONE, DIALOG_STYLE_MSGBOX, caption, info, button, "");
	return true;
}

GetPlayerID(playerid, name[])
{
	new count = 0;
	new playa = -1;

	foreach(new i: Player)
	{
		if(strfind(ReturnName(i), name, true) != -1)
		{
			playa = i;
			count ++;
		}
	}

	if(count == 0)
	{
		return -1;
	}
	if(count > 1)
	{
		if(IsPlayerConnected(playerid)) SendCustomMessage(playerid, "Info", "More than 1 player found, please search again.");
		return -1;
	}
	if(playa != -1)
	{
		return playa;
	}

	return -1;
}

stock GetPlayerID2(name[], underscore = 1)
{
    foreach (new i : Player) if(!strcmp(ReturnName(i, underscore), name, true)) {
        return i;
    }
    return INVALID_PLAYER_ID;
}

SetPlayerHunger(playerid, Float:value)
{
    PlayerData[playerid][pHunger] = value;

    if(PlayerData[playerid][pHunger] > 100)
        PlayerData[playerid][pHunger] = 100;

    else if(PlayerData[playerid][pHunger] < 0)
        PlayerData[playerid][pHunger] = 0;

    if(PlayerData[playerid][pHudMode] == 0 && !PlayerData[playerid][pTogHUD]) 
	{
		//#if defined CIRCLE_HUD
		//ShowPlayerCircleProgress(playerid, floatround(PlayerData[playerid][pHunger] / 100 * 100.0), 40.00 + CIRCLE_POS_X, 428.259460 + CIRCLE_POS_Y, X11_YELLOW_4);
		//#else
		//PlayerTextDrawTextSize(playerid, HUNGER_TD[playerid], 14.500000, PlayerData[playerid][pHunger] * (-13.000000/100));
		//PlayerTextDrawShow(playerid, HUNGER_TD[playerid]);
		//PlayerTextDrawShow(playerid, HUD_ICONS[playerid][2]);
    }
    return 1;
}

SetPlayerThirst(playerid, Float:value)
{
    PlayerData[playerid][pThirst] = value;

    if(PlayerData[playerid][pThirst] > 100)
        PlayerData[playerid][pThirst] = 100;

    else if(PlayerData[playerid][pThirst] < 0)
        PlayerData[playerid][pThirst] = 0;

    if(PlayerData[playerid][pHudMode] == 0 && !PlayerData[playerid][pTogHUD]) 
	{
		//#if defined CIRCLE_HUD
		//ShowPlayerCircleProgress2(playerid, floatround(PlayerData[playerid][pThirst] / 100 * 100.0), 62.00 + CIRCLE_POS_X + 4.0, 428.259460 + CIRCLE_POS_Y, COLOR_LIGHTBLUE);
		//#else
		//PlayerTextDrawTextSize(playerid, THIRST_TD[playerid], 14.500000, PlayerData[playerid][pThirst] * (-13.000000/100));
		//PlayerTextDrawShow(playerid, THIRST_TD[playerid]);
		//PlayerTextDrawShow(playerid, HUD_ICONS[playerid][1]);
		//#endif
    }
    return 1;
}

SetPlayerStress(playerid, Float:value)
{
    PlayerData[playerid][pStress] = value;

    if(PlayerData[playerid][pStress] > 100)
        PlayerData[playerid][pStress] = 100;

    else if(PlayerData[playerid][pStress] < 0)
        PlayerData[playerid][pStress] = 0;

    if(PlayerData[playerid][pHudMode] == 0 && !PlayerData[playerid][pTogHUD]) 
	{
		//#if defined CIRCLE_HUD
		//ShowPlayerCircleProgress3(playerid, floatround(PlayerData[playerid][pStress] / 100 * 100.0), 84.00  + CIRCLE_POS_X + 8.0, 428.259460 + CIRCLE_POS_Y, X11_TOMATO);
		//#else
		//PlayerTextDrawTextSize(playerid, STRESS_TD[playerid], 14.500000, PlayerData[playerid][pStress] * (-13.000000/100));
		//PlayerTextDrawShow(playerid, STRESS_TD[playerid]);
		//PlayerTextDrawShow(playerid, HUD_ICONS[playerid][0]);
		//#endif
    }
    return 1;
}

stock GetWeekDay2(day=0, month=0, year=0)
{
	if(!day)
			getdate(year, month, day);
	new
		szWeekDay,
		j,
		e;

	if(month <= 2)
	{
		month += 12;
		--year;
	}

	j = year % 100;
	e = year / 100;

	switch((day + (month+1)*26/10 + j + j/4 + e/4 - 2*e) % 7)
	{
		case 0: szWeekDay = 0; // sabtu
		case 1: szWeekDay = 1; // minggu
		case 2: szWeekDay = 2; // senin
		case 3: szWeekDay = 3; // selasa
		case 4: szWeekDay = 4; // rabu
		case 5: szWeekDay = 5; // kamis
		case 6: szWeekDay = 6; // jumat
	}
	return szWeekDay;
}

SetPlayerDynamicPos(playerid, Float:x, Float:y, Float:z)
{
    SetPlayerPos(playerid, x, y, z);
}

ColouredText(text[])
{
    new
        pos = -1,
        string[144]
    ;
    strmid(string, text, 0, 128, (sizeof(string) - 16));

    while((pos = strfind(string, "#", true, (pos + 1))) != -1)
    {
        new
            i = (pos + 1),
            hexCount
        ;
        for( ; ((string[i] != 0) && (hexCount < 6)); ++i, ++hexCount)
        {
            if(!(('a' <= string[i] <= 'f') || ('A' <= string[i] <= 'F') || ('0' <= string[i] <= '9')))
            {
                    break;
            }
        }
        if((hexCount == 6) && !(hexCount < 6))
        {
            string[pos] = '{';
            strins(string, "}", i);
        }
    }
    return string;
}

stock CreateVehicleObject(objectid, vehicleid, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz)
{
	new object = CreateDynamicObject(objectid, 0, 0, 0, 0, 0, 0);
	AttachDynamicObjectToVehicle(object, vehicleid, x, y, z, rx, ry, rz);
	return object;
}

Function:Float:PlayerPosX(playerid)
{
	new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid, x, y ,z);
	return x;
}
Function:Float:PlayerPosY(playerid)
{
	new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid, x, y ,z);
	return y;
}
Function:Float:PlayerPosZ(playerid)
{
	new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid, x, y ,z);
	return z;
}
Function:Float:PlayerPosA(playerid)
{
	new Float:a;
	GetPlayerFacingAngle(playerid, a);
	return a;
}

stock GetNearestVehicle2(playerid, Float:radius = 4.5 )
{
	static
	    Float:fX,
	    Float:fY,
	    Float:fZ;

	foreach(new i : Vehicle) if (IsValidVehicle(i) && GetVehiclePos(i, fX, fY, fZ))
	{
	    if (IsPlayerInRangeOfPoint(playerid, radius, fX, fY, fZ)) return i;
	}
	return INVALID_VEHICLE_ID;
}

IsNearDropItemModel(playerid, model)
{
    new itemid = -1;
    if((itemid = Item_Nearest(playerid)) != -1 && DroppedItems[itemid][droppedModel] == model && IsPlayerInRangeOfPoint(playerid, 2.0, DroppedItems[itemid][droppedPos][0], DroppedItems[itemid][droppedPos][1], DroppedItems[itemid][droppedPos][2]) && GetPlayerInterior(playerid) == DroppedItems[itemid][droppedInt] && GetPlayerVirtualWorld(playerid) == DroppedItems[itemid][droppedWorld])
        return 1;

    return 0;
}

stock SetPlayerActivityTime(playerid, value)
{
	PlayerData[playerid][pActivityTime] = value;
	return 1;
}

/*function:UpdateNametagAdmin1()
{
    for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
    {
        if(IsPlayerConnected(i))
        {
            new nametag[128], playername[MAX_PLAYER_NAME], Float:armour;
            GetPlayerArmour(i, armour);
            GetPlayerName(i, playername, sizeof(playername));
            if(armour > 1.0)
            {
                format(nametag, sizeof(nametag), "{FFFFFF}Sedang Bertugas\n%s [%d]\n"YELLOW_E"%s", AccountData[i][pUsername], i,  GetAdminRank(i));
            }
            else
            {
                format(nametag, sizeof(nametag), "{FFFFFF}Sedang Bertugas\n%s [%d]\n"YELLOW_E"%s", AccountData[i][pUsername], i, GetAdminRank(i));
            }
            UpdateDynamic3DTextLabelText(pData[i][AdminTag], 0xFFFFFFFF, nametag);
        }
    }
	return 1;
}*/
Function:UpdateNametagAdmin()
{
    for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
    {
        if(IsPlayerConnected(i))
        {
            new nametag[128], playername[MAX_PLAYER_NAME], Float:armour;
            GetPlayerArmour(i, armour);
            GetPlayerName(i, playername, sizeof(playername));
            if(armour > 1.0)
            {
                format(nametag, sizeof(nametag), "{FFFFFF}Sedang Bertugas\n"RED"%s", GetAdminRank(i));
            }
            else
            {
                format(nametag, sizeof(nametag), "{FFFFFF}Sedang Bertugas\n"RED"%s", GetAdminRank(i));
            }
            UpdateDynamic3DTextLabelText(PlayerData[i][AdminTag], 0xFFFFFFFF, nametag);
        }
    }
}

stock ShowTollTD(playerid, opsi){
	switch(opsi) {
        case 0: {
	        for(new i=0; i < 29; i++) {
		        PlayerTextDrawHide(playerid, PlayerTollTD[playerid][i]);
		    }
		}
		case 1: {
			for(new i=0; i < 29; i++) {
		        PlayerTextDrawShow(playerid, PlayerTollTD[playerid][i]);
		    }
		}
	}
	return 1;
}
