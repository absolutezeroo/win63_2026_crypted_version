package com.sulake.habbo.inventory.wired_trading.requirements
{
   import _SafePkg_3188.ChestItemType;
   import _SafePkg_4037.TradeRequirementNode;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.TradeRequirement;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRule;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import flash.utils.Dictionary;
   
   public class TradeRequirementWrapper
   {
      
      private var _SafeStr_6760:TradeRequirement;
      
      private var _SafeStr_9797:Boolean = false;
      
      private var _SafeStr_8289:Dictionary = null;
      
      private var _SafeStr_7584:Dictionary = null;
      
      private var _SafeStr_7946:Dictionary = null;
      
      public function TradeRequirementWrapper(param1:TradeRequirement)
      {
         var _loc3_:ChestItemType = null;
         super();
         _SafeStr_6760 = param1;
         if(_SafeStr_6760.rules != null && _SafeStr_6760.rules.youGiveRule != null)
         {
            _SafeStr_8289 = new Dictionary();
            _SafeStr_7584 = new Dictionary();
            _SafeStr_7946 = new Dictionary();
            for each(var _loc4_ in _SafeStr_6760.rules.youGiveRule)
            {
               for each(var _loc2_ in _loc4_.nodes)
               {
                  if(_loc2_.type == TradeRequirementNode.TYPE_COIN)
                  {
                     _SafeStr_9797 = true;
                  }
                  else if(_loc2_.type == TradeRequirementNode.TYPE_FURNI)
                  {
                     _loc3_ = _loc2_.itemType;
                     if(!_loc3_.isWallItem)
                     {
                        _SafeStr_7584[_loc3_.typeId] = true;
                     }
                     else
                     {
                        if(_loc3_.legacyPosterId.length > 0)
                        {
                           _SafeStr_7946[_loc3_.legacyPosterId] = true;
                        }
                        _SafeStr_8289[_loc3_.typeId] = true;
                     }
                  }
               }
            }
         }
      }
      
      public function get type() : int
      {
         return _SafeStr_6760.type;
      }
      
      public function get requirements() : TradeRequirement
      {
         return _SafeStr_6760;
      }
      
      public function canOfferCreditFurni() : Boolean
      {
         return _SafeStr_9797;
      }
      
      public function canOfferNormalFurni(param1:GroupItem) : Boolean
      {
         if(_SafeStr_8289 == null || _SafeStr_7584 == null || _SafeStr_7946 == null)
         {
            return false;
         }
         var _loc2_:FurnitureItem = param1.peek();
         if(_loc2_ == null)
         {
            return false;
         }
         if(!_loc2_.isWallItem)
         {
            return _loc2_.type in _SafeStr_7584;
         }
         if(_loc2_.category == 6 && !(_loc2_.stuffData.getLegacyString() in _SafeStr_7946))
         {
            return false;
         }
         return _loc2_.type in _SafeStr_8289;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_6760 = "_-J2w"
 * @identifier _SafeStr_7584 = "_-Xb"
 * @identifier _SafeStr_7946 = "_-k0"
 * @identifier _SafeStr_8289 = "_-V2k"
 * @identifier _SafeStr_9797 = "_-21v"
 */
