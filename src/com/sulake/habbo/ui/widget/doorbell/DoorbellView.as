package com.sulake.habbo.ui.widget.doorbell
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class DoorbellView
   {
      
      private var _SafeStr_5212:DoorbellWidget;
      
      private var _frame:_SafeCls_2110;
      
      private var _SafeStr_4652:IItemListWindow;
      
      public function DoorbellView(param1:DoorbellWidget)
      {
         super();
         _SafeStr_5212 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_4652 = null;
         _SafeStr_5212 = null;
         if(_frame)
         {
            _frame.dispose();
            _frame = null;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(_SafeStr_5212.users.length == 0)
         {
            hide();
            return;
         }
         if(_frame == null)
         {
            createMainWindow();
         }
         _frame.visible = true;
         if(_SafeStr_4652 != null)
         {
            _SafeStr_4652.destroyListItems();
            _loc1_ = 0;
            while(_loc1_ < _SafeStr_5212.users.length)
            {
               _SafeStr_4652.addListItem(createListItem(_SafeStr_5212.users[_loc1_] as String,_loc1_));
               _loc1_++;
            }
         }
      }
      
      public function get mainWindow() : _SafeCls_1728
      {
         return _frame;
      }
      
      private function createListItem(param1:String, param2:int) : _SafeCls_1728
      {
         var _loc5_:_SafeCls_1728 = null;
         var _loc4_:XmlAsset = _SafeStr_5212.assets.getAssetByName("doorbell_list_entry") as XmlAsset;
         var _loc3_:_SafeCls_1828 = _SafeStr_5212.windowManager.buildFromXML(_loc4_.content as XML) as _SafeCls_1828;
         if(_loc3_ == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         var _loc6_:ITextWindow = _loc3_.findChildByName("user_name") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = param1;
         }
         _loc3_.name = param1;
         if(param2 % 2 == 0)
         {
            _loc3_.color = 4294967295;
         }
         _loc5_ = _loc3_.findChildByName("accept");
         if(_loc5_ != null)
         {
            _loc5_.addEventListener("WME_CLICK",onButtonClicked);
         }
         _loc5_ = _loc3_.findChildByName("deny");
         if(_loc5_ != null)
         {
            _loc5_.addEventListener("WME_CLICK",onButtonClicked);
         }
         return _loc3_;
      }
      
      private function hide() : void
      {
         if(_frame)
         {
            _frame.dispose();
            _frame = null;
         }
      }
      
      private function createMainWindow() : void
      {
         if(_frame != null)
         {
            return;
         }
         var _loc2_:XmlAsset = _SafeStr_5212.assets.getAssetByName("doorbell") as XmlAsset;
         _frame = _SafeStr_5212.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_2110;
         if(_frame == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_4652 = _frame.findChildByName("user_list") as IItemListWindow;
         _frame.visible = false;
         var _loc1_:_SafeCls_1728 = _frame.findChildByTag("close");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",onClose);
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_5212.denyAll();
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:String = param1.window.parent.name;
         switch(param1.window.name)
         {
            case "accept":
               _SafeStr_5212.accept(_loc2_);
               break;
            case "deny":
               _SafeStr_5212.deny(_loc2_);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_5212 = "_-TM"
 */
