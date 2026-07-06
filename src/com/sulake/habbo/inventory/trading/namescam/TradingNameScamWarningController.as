package com.sulake.habbo.inventory.trading.namescam
{
   import _SafePkg_1789._SafeCls_2154;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class TradingNameScamWarningController implements _SafeCls_47
   {
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _localization:_SafeCls_85;
      
      private var _communication:_SafeCls_73;
      
      private var _SafeStr_4550:TradingNameScamWarningView;
      
      private var _disposed:Boolean;
      
      public function TradingNameScamWarningController(param1:_SafeCls_63, param2:_SafeCls_76, param3:_SafeCls_85, param4:_SafeCls_73)
      {
         super();
         _windowManager = param1;
         _SafeStr_5517 = param2;
         _localization = param3;
         _communication = param4;
      }
      
      public function show(param1:TradingNameScamWarningData) : void
      {
         if(_disposed || param1 == null)
         {
            return;
         }
         if(_SafeStr_4550 == null || _SafeStr_4550.disposed)
         {
            _SafeStr_4550 = new TradingNameScamWarningView(this,_windowManager,_SafeStr_5517,_localization);
         }
         _SafeStr_4550.show(param1);
      }
      
      public function hide() : void
      {
         if(_SafeStr_4550 != null && !_SafeStr_4550.disposed)
         {
            _SafeStr_4550.hide();
         }
      }
      
      public function openProfile(param1:int) : void
      {
         if(_disposed || param1 <= 0 || _communication == null || _communication.connection == null)
         {
            return;
         }
         _communication.connection.send(new _SafeCls_2154(param1));
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _windowManager = null;
         _SafeStr_5517 = null;
         _localization = null;
         _communication = null;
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
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5517 = "_-A17"
 */
