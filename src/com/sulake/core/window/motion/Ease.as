package com.sulake.core.window.motion
{
   use namespace friend;
   
   public class Ease extends Interval
   {
      
      protected var _SafeStr_7075:Interval;
      
      public function Ease(param1:Interval)
      {
         super(param1.target,param1.duration);
         _SafeStr_7075 = param1;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_7075.start();
      }
      
      override friend function update(param1:Number) : void
      {
         super.friend::update(param1);
         _SafeStr_7075.update(param1);
      }
      
      override friend function stop() : void
      {
         super.friend::stop();
         _SafeStr_7075.stop();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7075 = "_-C2P"
 */
