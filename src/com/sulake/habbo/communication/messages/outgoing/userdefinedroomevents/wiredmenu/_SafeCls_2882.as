package com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2882 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_2882(param1:Dictionary)
      {
         var _loc5_:int = 0;
         _SafeStr_4642 = [];
         super();
         if(param1 == null)
         {
            _SafeStr_4642.push(0);
            return;
         }
         var _loc2_:int = 0;
         for(var _loc4_ in param1)
         {
            _loc2_ += 1;
         }
         _SafeStr_4642.push(_loc2_);
         for(var _loc3_ in param1)
         {
            _loc5_ = int(param1[_loc3_]);
            _SafeStr_4642.push(_loc3_);
            _SafeStr_4642.push(_loc5_);
         }
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
         _SafeStr_4642 = null;
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2882 = "_-Z2G"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
