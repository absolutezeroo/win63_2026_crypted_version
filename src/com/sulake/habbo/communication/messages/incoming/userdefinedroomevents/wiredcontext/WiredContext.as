package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.wiredcontext
{
   import _SafePkg_2576.AllVariablesInRoom;
   import _SafePkg_2576.SharedGlobalPlaceholderList;
   import _SafePkg_2576.SharedVariableList;
   import _SafePkg_2576.VariableInfoAndHolders;
   import _SafePkg_2576.VariableInfoAndValue;
   import _SafePkg_2576.VariableList;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class WiredContext
   {
      
      public static var _SafeStr_7234:WiredContext = new WiredContext(null);
      
      private var _SafeStr_9257:AllVariablesInRoom = null;
      
      private var _SafeStr_9947:VariableInfoAndHolders = null;
      
      private var _SafeStr_9791:VariableInfoAndHolders = null;
      
      private var _SafeStr_9931:VariableInfoAndValue = null;
      
      private var _SafeStr_10060:VariableList = null;
      
      private var _SafeStr_9127:SharedVariableList = null;
      
      private var _SafeStr_9524:SharedGlobalPlaceholderList = null;
      
      public function WiredContext(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super();
         if(param1 == null)
         {
            return;
         }
         var _loc4_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = param1.readInteger();
            switch(_loc2_)
            {
               case _SafeCls_4472._SafeStr_10442:
                  _SafeStr_9257 = new AllVariablesInRoom(param1);
                  break;
               case _SafeCls_4472._SafeStr_10336:
                  _SafeStr_9947 = new VariableInfoAndHolders(param1);
                  break;
               case _SafeCls_4472._SafeStr_10369:
                  _SafeStr_9791 = new VariableInfoAndHolders(param1);
                  break;
               case _SafeCls_4472._SafeStr_10438:
                  _SafeStr_9931 = new VariableInfoAndValue(param1);
                  break;
               case _SafeCls_4472._SafeStr_10388:
                  _SafeStr_9127 = new SharedVariableList(param1);
                  break;
               case _SafeCls_4472._SafeStr_10455:
                  _SafeStr_10060 = VariableList.createFromMessage(param1);
                  break;
               case _SafeCls_4472._SafeStr_10367:
                  _SafeStr_9524 = new SharedGlobalPlaceholderList(param1);
            }
            _loc3_++;
         }
      }
      
      public function get roomVariablesList() : AllVariablesInRoom
      {
         return _SafeStr_9257;
      }
      
      public function get furniVariableInfo() : VariableInfoAndHolders
      {
         return _SafeStr_9947;
      }
      
      public function get userVariableInfo() : VariableInfoAndHolders
      {
         return _SafeStr_9791;
      }
      
      public function get globalVariableInfo() : VariableInfoAndValue
      {
         return _SafeStr_9931;
      }
      
      public function get referenceVariablesList() : SharedVariableList
      {
         return _SafeStr_9127;
      }
      
      public function get referencePlaceholderList() : SharedGlobalPlaceholderList
      {
         return _SafeStr_9524;
      }
      
      public function get rulesetVariables() : VariableList
      {
         return _SafeStr_10060;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4472 = "_-y1Q"
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafeStr_7234 = "_-H27"
 * @identifier _SafeStr_9127 = "_-l5"
 * @identifier _SafeStr_9257 = "_-sR"
 * @identifier _SafeStr_9524 = "_-Y2F"
 * @identifier _SafeStr_9791 = "_-r15"
 * @identifier _SafeStr_9931 = "_-62x"
 * @identifier _SafeStr_9947 = "_-11t"
 * @identifier _SafeStr_10060 = "_-xN"
 * @identifier _SafeStr_10336 = "_-81B"
 * @identifier _SafeStr_10367 = "_-31n"
 * @identifier _SafeStr_10369 = "_-91g"
 * @identifier _SafeStr_10388 = "_-82A"
 * @identifier _SafeStr_10438 = "_-71t"
 * @identifier _SafeStr_10442 = "_-61j"
 * @identifier _SafeStr_10455 = "_-A1i"
 */
