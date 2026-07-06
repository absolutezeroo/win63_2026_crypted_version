package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.events.RoomObjectDataRequestEvent;
   
   public class _SafeCls_2249 extends _SafeCls_1722
   {
      
      public function _SafeCls_2249()
      {
         super();
      }
      
      override public function get widget() : String
      {
         return "RWE_YOUTUBE";
      }
      
      override public function getEventTypes() : Array
      {
         return getAllEventTypes(super.getEventTypes(),["RODRE_URL_PREFIX"]);
      }
      
      override public function update(param1:int) : void
      {
         super.update(param1);
         if(!object.getModel().hasString("session_url_prefix"))
         {
            eventDispatcher.dispatchEvent(new RoomObjectDataRequestEvent("RODRE_URL_PREFIX",object));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1722 = "_-41r"
 * @identifier _SafeCls_2249 = "_-D6"
 */
