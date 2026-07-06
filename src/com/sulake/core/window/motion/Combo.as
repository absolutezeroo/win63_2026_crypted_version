package com.sulake.core.window.motion
{
   use namespace friend;
   
   public class Combo extends Motion
   {
      
      private var _SafeStr_5881:Vector.<Motion> = new Vector.<Motion>();
      
      private var _SafeStr_7725:Vector.<Motion> = new Vector.<Motion>();
      
      public function Combo(... rest)
      {
         for each(var _loc2_ in rest)
         {
            _SafeStr_5881.push(_loc2_);
         }
         super(_SafeStr_5881.length > 0 ? _SafeStr_5881[0].target : null);
      }
      
      override friend function start() : void
      {
         super.friend::start();
         for each(var _loc1_ in _SafeStr_5881)
         {
            _loc1_.start();
         }
      }
      
      override friend function tick(param1:int) : void
      {
         var _loc2_:Motion = null;
         super.friend::tick(param1);
         while(true)
         {
            _loc2_ = _SafeStr_7725.pop();
            if(_loc2_ == null)
            {
               break;
            }
            _SafeStr_5881.splice(_SafeStr_7725.indexOf(_loc2_),1);
            if(_loc2_.running)
            {
               _loc2_.stop();
            }
         }
         for each(_loc2_ in _SafeStr_5881)
         {
            if(_loc2_.running)
            {
               _loc2_.tick(param1);
            }
            if(_loc2_.complete)
            {
               _SafeStr_7725.push(_loc2_);
            }
         }
         if(_SafeStr_5881.length > 0)
         {
            for each(_loc2_ in _SafeStr_5881)
            {
               _SafeStr_4743 = _loc2_.target;
               if(_SafeStr_4743 && !_SafeStr_4743.disposed)
               {
                  break;
               }
            }
            _SafeStr_4819 = false;
         }
         else
         {
            _SafeStr_4819 = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4743 = "_-v1S"
 * @identifier _SafeStr_4819 = "_-T1C"
 * @identifier _SafeStr_5881 = "_-L25"
 * @identifier _SafeStr_7725 = "_-E2q"
 */
