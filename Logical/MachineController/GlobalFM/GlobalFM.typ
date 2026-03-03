(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: GlobalFM
 * File: GlobalFM.typ
 * Author: 109399
 ********************************************************************
 * Local data types of program GlobalFM
 ********************************************************************)

TYPE
	t_GlobalFm : 
		(
		CREATE_FOLDER,
		LOAD_RECIPE_MC,
		LOAD_RECIPE_MODULE,
		RUN_RECIPE_MC,
		EDIT_RECIPE_MC,
		RUN_RECIPE_MODULE,
		EDIT_RECIPE_MODULE,
		SAVE_RECIPE,
		COPY_RECIPE,
		DEL_RECIPE,
		LIST_RECIPE,
		LOAD_CONFIG,
		SAVE_CONFIG,
		LOAD_ALARM,
		LOAD_STATS,
		WAIT_COMMAND_DONE,
		GLOBAL_FM_IDLE
		);
	t_GlobalFmMacroState : 
		(
		MACRO_STATE_DISABLE, (*Macromodule not configured, disabled or not responding*)
		MACRO_STATE_ENABLE, (*Macromodule ready to receive command*)
		MACRO_STATE_SUCCESS, (*Recipe loaded successfully*)
		MACRO_STATE_RUN_SUCCESS, (*Recipe run successfully*)
		MACRO_STATE_CREATE_SUCCESS, (*Default recipe created sucessfully*)
		MACRO_STATE_NOCREATE, (*Don't create default recipe*)
		MACRO_STATE_CREATE_FAIL, (*Failed creating default recipe*)
		MACRO_STATE_LOAD_FAIL, (*Failed loading recipe*)
		MACRO_STATE_LOAD_DEFAULT_FAIL, (*Failed loading default recipe*)
		MACRO_STATE_RUN_FAIL, (*Failed running recipe*)
		MACRO_STATE_SAVE_FAIL (*Failed saving file*)
		);
END_TYPE
