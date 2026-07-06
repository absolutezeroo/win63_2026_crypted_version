package com.sulake.habbo.session.handler
{
   import _SafePkg_2975._SafeCls_3879;
   import _SafePkg_2475._SafeCls_2835;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.session.IRoomHandlerListener;
   
   public class AvatarEffectsHandler extends BaseHandler
   {
      
      public function AvatarEffectsHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
      }
      
      private function onAvatarEffects(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_2835 = param1 as _SafeCls_2835;
         var _loc2_:_SafeCls_3879 = _loc3_.getParser() as _SafeCls_3879;
         _SafeCls_51.log("Received active avatar effects: " + _loc2_.effects);
         if(listener && listener.events)
         {
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_2835 = "_-W1F"
 * @identifier _SafeCls_3879 = "_-T2W"
 * @identifier _SafePkg_2475 = "_-i16"
 * @identifier _SafePkg_2975 = "_-F1t"
 */
