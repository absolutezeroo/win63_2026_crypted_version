package com.sulake.core.utils.profiler
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import flash.utils.getQualifiedClassName;
   
   public class ProfilerAgent extends ProfilerAgentTask implements _SafeCls_47
   {
      
      protected var _receiver:_SafeCls_64;
      
      public function ProfilerAgent(param1:_SafeCls_64)
      {
         _receiver = param1;
         var _loc2_:String = getQualifiedClassName(_receiver);
         super(_loc2_.slice(_loc2_.lastIndexOf(":") + 1,_loc2_.length));
      }
      
      public function get receiver() : _SafeCls_64
      {
         return _receiver;
      }
      
      override public function dispose() : void
      {
         _receiver = null;
         super.dispose();
      }
      
      public function update(param1:int) : void
      {
         if(!paused)
         {
            super.start();
            _receiver.update(param1);
            super.stop();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_64 = "_-n1m"
 */
