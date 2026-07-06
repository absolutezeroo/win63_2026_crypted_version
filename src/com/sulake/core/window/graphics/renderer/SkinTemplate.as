package com.sulake.core.window.graphics.renderer
{
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.window.utils.ChildEntityArray;
   
   public class SkinTemplate extends ChildEntityArray implements ISkinTemplate
   {
      
      protected var _name:String;
      
      protected var _SafeStr_5171:_SafeCls_1742;
      
      public function SkinTemplate(param1:String, param2:_SafeCls_1742)
      {
         super();
         _name = param1;
         _SafeStr_5171 = param2;
      }
      
      public function get id() : uint
      {
         return 0;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get asset() : _SafeCls_1742
      {
         return _SafeStr_5171;
      }
      
      public function dispose() : void
      {
         var _loc2_:* = 0;
         var _loc1_:uint = uint(this.numChildren);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this.removeChildAt(0);
            _loc2_++;
         }
         _SafeStr_5171 = null;
         _name = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeStr_5171 = "_-aU"
 */
