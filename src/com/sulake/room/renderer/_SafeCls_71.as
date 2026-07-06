package com.sulake.room.renderer
{
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_71 extends _SafeCls_50 implements IRoomRendererFactory
   {
      
      public function _SafeCls_71(param1:_SafeCls_54, param2:uint = 0)
      {
         super(param1,param2);
      }
      
      public function createRenderer() : IRoomRenderer
      {
         return new _SafeCls_2253(this);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_71 = "_-V2l"
 * @identifier _SafeCls_2253 = "_-o1u"
 */
