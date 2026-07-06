package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_1728;
   
   use namespace friend;
   
   public class Motion
   {
      
      protected var _SafeStr_4743:_SafeCls_1728;
      
      protected var _SafeStr_5444:Boolean;
      
      protected var _SafeStr_4819:Boolean = true;
      
      protected var _SafeStr_8499:String;
      
      public function Motion(param1:_SafeCls_1728)
      {
         super();
         _SafeStr_4743 = param1;
      }
      
      public function get running() : Boolean
      {
         return _SafeStr_5444 && _SafeStr_4743 && !_SafeStr_4743.disposed;
      }
      
      public function get complete() : Boolean
      {
         return _SafeStr_4819;
      }
      
      public function set target(param1:_SafeCls_1728) : void
      {
         _SafeStr_4743 = param1;
      }
      
      public function get target() : _SafeCls_1728
      {
         return _SafeStr_4743;
      }
      
      public function set tag(param1:String) : void
      {
         _SafeStr_8499 = param1;
      }
      
      public function get tag() : String
      {
         return _SafeStr_8499;
      }
      
      friend function start() : void
      {
         _SafeStr_5444 = true;
      }
      
      friend function update(param1:Number) : void
      {
      }
      
      friend function stop() : void
      {
         _SafeStr_4743 = null;
         _SafeStr_5444 = false;
      }
      
      friend function tick(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4743 = "_-v1S"
 * @identifier _SafeStr_4819 = "_-T1C"
 * @identifier _SafeStr_5444 = "_-62Y"
 * @identifier _SafeStr_8499 = "_-r3"
 */
