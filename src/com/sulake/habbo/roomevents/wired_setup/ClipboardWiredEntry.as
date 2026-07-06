package com.sulake.habbo.roomevents.wired_setup
{
   public class ClipboardWiredEntry
   {
      
      private var _intParams:Array;
      
      private var _SafeStr_6686:String;
      
      private var _SafeStr_7468:Array;
      
      private var _SafeStr_7374:Array;
      
      private var _stuffIds2:Array;
      
      private var _furniSourceTypes:Array;
      
      private var _userSourceTypes:Array;
      
      private var _delayInPulses:int = 0;
      
      private var _quantifierCode:int = 0;
      
      private var _SafeStr_8011:Boolean = false;
      
      private var _SafeStr_8215:Boolean = false;
      
      public function ClipboardWiredEntry(param1:Array, param2:String, param3:Array, param4:Array, param5:Array, param6:Array, param7:Array)
      {
         super();
         _intParams = param1;
         _SafeStr_6686 = param2;
         _SafeStr_7468 = param3;
         _SafeStr_7374 = param4;
         _stuffIds2 = param5;
         _furniSourceTypes = param6;
         _userSourceTypes = param7;
      }
      
      public function get intParams() : Array
      {
         return _intParams;
      }
      
      public function get stringParam() : String
      {
         return _SafeStr_6686;
      }
      
      public function get variableIds() : Array
      {
         return _SafeStr_7468;
      }
      
      public function get stuffIds() : Array
      {
         return _SafeStr_7374;
      }
      
      public function get stuffIds2() : Array
      {
         return _stuffIds2;
      }
      
      public function get furniSourceTypes() : Array
      {
         return _furniSourceTypes;
      }
      
      public function get userSourceTypes() : Array
      {
         return _userSourceTypes;
      }
      
      public function get delayInPulses() : int
      {
         return _delayInPulses;
      }
      
      public function get quantifierCode() : int
      {
         return _quantifierCode;
      }
      
      public function get isFilter() : Boolean
      {
         return _SafeStr_8011;
      }
      
      public function get isInvert() : Boolean
      {
         return _SafeStr_8215;
      }
      
      public function set delayInPulses(param1:int) : void
      {
         _delayInPulses = param1;
      }
      
      public function set quantifierCode(param1:int) : void
      {
         _quantifierCode = param1;
      }
      
      public function set isFilter(param1:Boolean) : void
      {
         _SafeStr_8011 = param1;
      }
      
      public function set isInvert(param1:Boolean) : void
      {
         _SafeStr_8215 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6686 = "_-fZ"
 * @identifier _SafeStr_7374 = "_-j1u"
 * @identifier _SafeStr_7468 = "_-hv"
 * @identifier _SafeStr_8011 = "_-ht"
 * @identifier _SafeStr_8215 = "_-Va"
 */
