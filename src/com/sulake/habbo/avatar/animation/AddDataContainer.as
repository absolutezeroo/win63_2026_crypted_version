package com.sulake.habbo.avatar.animation
{
   public class AddDataContainer
   {
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_7605:String;
      
      private var _SafeStr_6952:String;
      
      private var _SafeStr_8779:String;
      
      private var _SafeStr_5600:Number = 1;
      
      public function AddDataContainer(param1:XML)
      {
         super();
         _SafeStr_4872 = String(param1.@id);
         _SafeStr_7605 = String(param1.@align);
         _SafeStr_6952 = String(param1.@base);
         _SafeStr_8779 = String(param1.@ink);
         var _loc2_:String = String(param1.@blend);
         if(_loc2_.length > 0)
         {
            _SafeStr_5600 = Number(_loc2_);
            if(_SafeStr_5600 > 1)
            {
               _SafeStr_5600 /= 100;
            }
         }
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get align() : String
      {
         return _SafeStr_7605;
      }
      
      public function get base() : String
      {
         return _SafeStr_6952;
      }
      
      public function get ink() : String
      {
         return _SafeStr_8779;
      }
      
      public function get blend() : Number
      {
         return _SafeStr_5600;
      }
      
      public function get isBlended() : Boolean
      {
         return _SafeStr_5600 != 1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5600 = "_-D2X"
 * @identifier _SafeStr_6952 = "_-K1v"
 * @identifier _SafeStr_7605 = "_-Mn"
 * @identifier _SafeStr_8779 = "_-B26"
 */
