package _SafePkg_2789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3383 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_3383(param1:_SafeCls_3931)
      {
         var _loc4_:Array = null;
         _SafeStr_4642 = [];
         super();
         _SafeStr_4642.push(param1.roomId);
         _SafeStr_4642.push(param1.name);
         _SafeStr_4642.push(param1.description);
         _SafeStr_4642.push(param1.doorMode);
         _SafeStr_4642.push(param1.password !== null ? param1.password : "");
         _SafeStr_4642.push(param1.maximumVisitors);
         _SafeStr_4642.push(param1.categoryId);
         if(param1.tags)
         {
            _loc4_ = [];
            for each(var _loc3_ in param1.tags)
            {
               if(_loc3_ && _loc3_ !== "")
               {
                  _loc4_.push(_loc3_);
               }
            }
            _SafeStr_4642.push(_loc4_.length);
            for each(var _loc2_ in _loc4_)
            {
               _SafeStr_4642.push(_loc2_);
            }
         }
         else
         {
            _SafeStr_4642.push(0);
         }
         _SafeStr_4642.push(param1.tradeMode);
         _SafeStr_4642.push(param1.allowPets);
         _SafeStr_4642.push(param1.allowFoodConsume);
         _SafeStr_4642.push(param1.allowWalkThrough);
         _SafeStr_4642.push(param1.hideWalls);
         _SafeStr_4642.push(param1.wallThickness);
         _SafeStr_4642.push(param1.floorThickness);
         _SafeStr_4642.push(param1.whoCanMute);
         _SafeStr_4642.push(param1.whoCanKick);
         _SafeStr_4642.push(param1.whoCanBan);
         _SafeStr_4642.push(param1.chatFloodSensitivity);
         _SafeStr_4642.push(param1.leaveOnDoorTileEnabled);
         _SafeStr_4642.push(param1.idleSleepEnabled);
         _SafeStr_4642.push(param1.idleSleepTimeoutSeconds);
         _SafeStr_4642.push(param1.idleAutokickEnabled);
         _SafeStr_4642.push(param1.idleAutokickTimeoutSeconds);
         _SafeStr_4642.push(param1.muteAllPets);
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
 * @identifier _SafeCls_3383 = "_-319"
 * @identifier _SafeCls_3931 = "_-U1o"
 * @identifier _SafePkg_2789 = "_-F1T"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
