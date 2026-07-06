package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   public class _SafeCls_4088 extends DefaultActionType
   {
      
      public function _SafeCls_4088()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.MOVE_FURNI_TO_USER;
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title.mv.0";
      }
      
      override public function userSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title.mv_user";
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4088 = "_-h1M"
 */
