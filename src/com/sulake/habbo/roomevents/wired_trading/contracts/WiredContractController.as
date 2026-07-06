package com.sulake.habbo.roomevents.wired_trading.contracts
{
   import _SafePkg_3120._SafeCls_3119;
   import _SafePkg_3120._SafeCls_3975;
   import _SafePkg_2430._SafeCls_2429;
   import _SafePkg_2430._SafeCls_3091;
   import _SafePkg_2430._SafeCls_3800;
   import _SafePkg_2588._SafeCls_2587;
   import _SafePkg_2588._SafeCls_3353;
   import _SafePkg_2588._SafeCls_3643;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_trading.UbuntuPresetManager;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers.AddEditContractElement;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers.PaymentContract;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers.RewardContract;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers.TradeContract;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers._SafeCls_2710;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers.util.AbstractContract;
   
   public class WiredContractController implements _SafeCls_2293
   {
      
      private var _disposed:Boolean = false;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_4640:PresetManager;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_7220:int = -1;
      
      private var _SafeStr_5388:AddEditContractElement;
      
      private var _SafeStr_5445:PaymentContract;
      
      private var _SafeStr_5367:RewardContract;
      
      private var _SafeStr_5446:TradeContract;
      
      private var _xCache:int = 2147483647;
      
      private var _yCache:int = 2147483647;
      
      public function WiredContractController(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         _SafeStr_4640 = new UbuntuPresetManager(param1);
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_3800(onOpenContract));
         _messageEvents.push(new _SafeCls_2429(onContractContents));
         _messageEvents.push(new _SafeCls_3091(onContractUpdateResult));
         for each(var _loc2_ in _messageEvents)
         {
            addMessageEvent(_loc2_);
         }
      }
      
      private function onOpenContract(param1:_SafeCls_3800) : void
      {
         var _loc2_:_SafeCls_3353 = param1.getParser();
         _SafeStr_7220 = _loc2_.contractId;
         communicationManager.connection.send(new _SafeCls_3975(_SafeStr_7220));
      }
      
      private function onContractContents(param1:_SafeCls_2429) : void
      {
         var _loc2_:_SafeCls_2587 = param1.getParser();
         if(_loc2_.contractId != _SafeStr_7220)
         {
            return;
         }
         _SafeStr_7220 = -1;
         closeAllOpenFrames();
         var _loc3_:_SafeCls_2710 = null;
         if(_loc2_.contractType == 0)
         {
            if(_SafeStr_5445 == null)
            {
               _SafeStr_5445 = new PaymentContract(this,_SafeStr_4640);
            }
            _SafeStr_5445.show(_loc2_);
            _loc3_ = _SafeStr_5445;
         }
         else if(_loc2_.contractType == 1)
         {
            if(_SafeStr_5446 == null)
            {
               _SafeStr_5446 = new TradeContract(this,_SafeStr_4640);
            }
            _SafeStr_5446.show(_loc2_);
            _loc3_ = _SafeStr_5446;
         }
         else if(_loc2_.contractType == 2)
         {
            if(_SafeStr_5367 == null)
            {
               _SafeStr_5367 = new RewardContract(this,_SafeStr_4640);
            }
            _SafeStr_5367.show(_loc2_);
            _loc3_ = _SafeStr_5367;
         }
         if(_loc3_ != null && !(_yCache == 2147483647 || _xCache == 2147483647))
         {
            _loc3_.window.y = _yCache;
            _loc3_.window.x = _xCache;
         }
      }
      
      public function saveContract(param1:AbstractContract) : void
      {
         var _loc3_:String = param1.validate();
         if(_loc3_ != null)
         {
            _roomEvents.windowManager.alert("${wiredfurni.error.title}",_loc3_,0,null);
            return;
         }
         var _loc2_:Array = [];
         param1.addContentsToComposer(_loc2_);
         communicationManager.connection.send(new _SafeCls_3119(_loc2_));
      }
      
      private function onContractUpdateResult(param1:_SafeCls_3091) : void
      {
         var _loc4_:String = null;
         var _loc3_:String = null;
         var _loc2_:_SafeCls_3643 = param1.getParser();
         if(_loc2_.isSuccess)
         {
            closeAllOpenFrames();
            return;
         }
         _loc4_ = "wiredcontracts.error." + _loc2_.failCode;
         _loc3_ = _roomEvents.localization.getLocalizationWithParams(_loc4_,_loc4_);
         _roomEvents.windowManager.alert("${wiredfurni.error.title}",_loc3_,0,null);
      }
      
      public function clear() : void
      {
         closeAllOpenFrames();
         _xCache = 2147483647;
         _yCache = 2147483647;
         if(_SafeStr_5388 != null)
         {
            _SafeStr_5388.forgetLocation();
         }
      }
      
      public function closeAllOpenFrames() : void
      {
         if(_SafeStr_5388)
         {
            _SafeStr_5388.hide();
         }
         if(_SafeStr_5445 && _SafeStr_5445.isShowing())
         {
            _SafeStr_5445.hide();
         }
         else if(_SafeStr_5367 && _SafeStr_5367.isShowing())
         {
            _SafeStr_5367.hide();
         }
         else if(_SafeStr_5446 && _SafeStr_5446.isShowing())
         {
            _SafeStr_5446.hide();
         }
      }
      
      public function cacheWindowLocation(param1:_SafeCls_1728) : void
      {
         _yCache = param1.y;
         _xCache = param1.x;
      }
      
      public function get addEditContractElement() : AddEditContractElement
      {
         if(_SafeStr_5388 == null)
         {
            _SafeStr_5388 = new AddEditContractElement(this,_SafeStr_4640);
         }
         return _SafeStr_5388;
      }
      
      public function get communicationManager() : _SafeCls_73
      {
         return _roomEvents.communication;
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!communicationManager)
         {
            return;
         }
         communicationManager.addHabboConnectionMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(!communicationManager)
         {
            return;
         }
         communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_5388 != null)
         {
            _SafeStr_5388.dispose();
            _SafeStr_5388 = null;
         }
         if(_SafeStr_5446 != null)
         {
            _SafeStr_5446.dispose();
            _SafeStr_5446 = null;
         }
         if(_SafeStr_5367 != null)
         {
            _SafeStr_5367.dispose();
            _SafeStr_5367 = null;
         }
         if(_SafeStr_5445 != null)
         {
            _SafeStr_5445.dispose();
            _SafeStr_5445 = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _SafeStr_4640 = null;
         _roomEvents = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2293 = "_-K2G"
 * @identifier _SafeCls_2429 = "_-Dw"
 * @identifier _SafeCls_2587 = "_-5s"
 * @identifier _SafeCls_2710 = "_-X18"
 * @identifier _SafeCls_3091 = "_-M2l"
 * @identifier _SafeCls_3119 = "_-J1r"
 * @identifier _SafeCls_3353 = "_-L1E"
 * @identifier _SafeCls_3643 = "_-kr"
 * @identifier _SafeCls_3800 = "_-q1W"
 * @identifier _SafeCls_3975 = "_-XW"
 * @identifier _SafePkg_2430 = "_-g1i"
 * @identifier _SafePkg_2588 = "_-w1q"
 * @identifier _SafePkg_3120 = "_-91T"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_5367 = "_-sm"
 * @identifier _SafeStr_5388 = "_-L2S"
 * @identifier _SafeStr_5445 = "_-Fe"
 * @identifier _SafeStr_5446 = "_-O2B"
 * @identifier _SafeStr_7220 = "_-J5"
 */
