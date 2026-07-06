package com.sulake.habbo.session.handler
{
   import _SafePkg_3212._SafeCls_3267;
   import _SafePkg_3212._SafeCls_3211;
   import _SafePkg_2737._SafeCls_3827;
   import _SafePkg_2737._SafeCls_3125;
   import _SafePkg_2737._SafeCls_2736;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomPermissionsHandler extends BaseHandler
   {
      
      public function RoomPermissionsHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_3125(onYouAreController));
         param1.addMessageEvent(new _SafeCls_3827(onYouAreNotController));
         param1.addMessageEvent(new _SafeCls_2736(onYouAreOwner));
      }
      
      private function onYouAreController(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_3125 = param1 as _SafeCls_3125;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3211 = _loc4_.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_loc2_.flatId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.roomControllerLevel = _loc2_.roomControllerLevel;
      }
      
      private function onYouAreNotController(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_3827 = param1 as _SafeCls_3827;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3267 = _loc4_.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_loc2_.flatId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.roomControllerLevel = 0;
      }
      
      private function onYouAreOwner(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_2736 = param1 as _SafeCls_2736;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.isRoomOwner = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2736 = "_-ds"
 * @identifier _SafeCls_3125 = "_-91H"
 * @identifier _SafeCls_3211 = "_-51k"
 * @identifier _SafeCls_3267 = "_-41X"
 * @identifier _SafeCls_3827 = "_-01f"
 * @identifier _SafePkg_2737 = "_-ub"
 * @identifier _SafePkg_3212 = "_-Uh"
 * @identifier _SafeStr_4591 = "_-Ce"
 */
