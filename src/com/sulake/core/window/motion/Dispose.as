package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_1728;
   
   use namespace friend;
   
   public class Dispose extends Motion
   {
      
      public function Dispose(param1:_SafeCls_1728)
      {
         super(param1);
      }
      
      override friend function tick(param1:int) : void
      {
         super.friend::tick(param1);
         if(target && !target.disposed)
         {
            target.dispose();
            target = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 */
