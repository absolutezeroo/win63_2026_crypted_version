package com.sulake.core.window.motion
{
   use namespace friend;
   
   public class Queue extends Motion
   {
      
      private var _SafeStr_4951:Motion;
      
      private var _SafeStr_5438:Vector.<Motion> = new Vector.<Motion>();
      
      public function Queue(... rest)
      {
         super(rest ? Motion(rest[0]).target : null);
         for each(var _loc2_ in rest)
         {
            _SafeStr_5438.push(_loc2_);
         }
         _SafeStr_4951 = rest[0];
         _SafeStr_4819 = _SafeStr_4951 == null;
      }
      
      override public function get running() : Boolean
      {
         return _SafeStr_5444 && _SafeStr_4951 ? _SafeStr_4951.running : false;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_4951.start();
      }
      
      override friend function update(param1:Number) : void
      {
         super.friend::update(param1);
         if(_SafeStr_4951.running)
         {
            _SafeStr_4951.update(param1);
         }
      }
      
      override friend function stop() : void
      {
         super.friend::stop();
         _SafeStr_4951.stop();
      }
      
      override friend function tick(param1:int) : void
      {
         var _loc2_:int = 0;
         super.friend::tick(param1);
         _SafeStr_4951.tick(param1);
         if(_SafeStr_4951.complete)
         {
            _SafeStr_4951.stop();
            _loc2_ = _SafeStr_5438.indexOf(_SafeStr_4951);
            if(_loc2_ < _SafeStr_5438.length - 1)
            {
               _SafeStr_4951 = _SafeStr_5438[_loc2_ + 1];
               _SafeStr_4743 = _SafeStr_4951.target;
               _SafeStr_4951.start();
            }
            else
            {
               _SafeStr_4819 = true;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4743 = "_-v1S"
 * @identifier _SafeStr_4819 = "_-T1C"
 * @identifier _SafeStr_4951 = "_-BF"
 * @identifier _SafeStr_5438 = "_-Iy"
 * @identifier _SafeStr_5444 = "_-62Y"
 */
