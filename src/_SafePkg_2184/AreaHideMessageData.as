package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IAreaHideInfo;
   
   public class AreaHideMessageData implements IAreaHideInfo
   {
      
      private var _SafeStr_6628:int;
      
      private var _on:Boolean;
      
      private var _SafeStr_6295:int;
      
      private var _SafeStr_6455:int;
      
      private var _width:int;
      
      private var _length:int;
      
      private var _SafeStr_8861:Boolean;
      
      public function AreaHideMessageData(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_6628 = param1.readInteger();
         _on = param1.readBoolean();
         _SafeStr_6295 = param1.readInteger();
         _SafeStr_6455 = param1.readInteger();
         _width = param1.readInteger();
         _length = param1.readInteger();
         _SafeStr_8861 = param1.readBoolean();
      }
      
      public function get furniId() : int
      {
         return _SafeStr_6628;
      }
      
      public function get on() : Boolean
      {
         return _on;
      }
      
      public function get rootX() : int
      {
         return _SafeStr_6295;
      }
      
      public function get rootY() : int
      {
         return _SafeStr_6455;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get length() : int
      {
         return _length;
      }
      
      public function get invert() : Boolean
      {
         return _SafeStr_8861;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_6295 = "_-I5"
 * @identifier _SafeStr_6455 = "_-62F"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_8861 = "_-Pu"
 */
