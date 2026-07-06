package com.sulake.habbo.window.widgets
{
   import _SafePkg_1789._SafeCls_2154;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Matrix;
   
   public class IlluminaChatBubbleWidget implements IIlluminaChatBubbleWidget
   {
      
      public static const TYPE:String = "illumina_chat_bubble";
      
      private static const _SafeStr_10517:String = "illumina_chat_bubble:flipped";
      
      private static const USER_NAME_KEY:String = "illumina_chat_bubble:user_name";
      
      private static const FIGURE_KEY:String = "illumina_chat_bubble:figure";
      
      private static const MESSAGE_KEY:String = "illumina_chat_bubble:message";
      
      private static const _SafeStr_11129:int = 80;
      
      private static const _SafeStr_10576:int = 2;
      
      private static const _SafeStr_10644:int = -1;
      
      private static const HABBICON_DIRECTION_RIGHT:int = 1;
      
      private static const PENDING_MESSAGE_BLEND:Number = 0.45;
      
      private static var RESIZING_OFFSETS:int = 10;
      
      private static const FLIPPED_DEFAULT:PropertyStruct = new PropertyStruct("illumina_chat_bubble:flipped",false,"Boolean");
      
      private static const USER_NAME_DEFAULT:PropertyStruct = new PropertyStruct("illumina_chat_bubble:user_name","","String");
      
      private static const FIGURE_DEFAULT:PropertyStruct = new PropertyStruct("illumina_chat_bubble:figure","","String");
      
      private static const MESSAGE_DEFAULT:PropertyStruct = new PropertyStruct("illumina_chat_bubble:message","","String");
      
      private var _SafeStr_8471:ITextWindow;
      
      private var _SafeStr_8546:_SafeCls_1828;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _SafeStr_6072:Boolean = Boolean(FLIPPED_DEFAULT.value);
      
      private var _userName:ILabelWindow;
      
      private var _SafeStr_6125:_SafeCls_1728;
      
      private var _avatarWidget:_SafeCls_2592;
      
      private var _SafeStr_5780:_SafeCls_1728;
      
      private var _postTime:_SafeCls_3145;
      
      private var _offline:IRegionWindow;
      
      private var _arrowPoint:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_6595:Boolean;
      
      private var _SafeStr_4869:IItemListWindow;
      
      private var _SafeStr_9690:IItemListWindow;
      
      private var _messages:Vector.<_SafeCls_2676> = new Vector.<_SafeCls_2676>(0);
      
      private var _SafeStr_5683:Array = [];
      
      private var _SafeStr_7758:Boolean;
      
      private var _SafeStr_8931:int = 0;
      
      public function IlluminaChatBubbleWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("illumina_chat_bubble_xml").content as XML) as _SafeCls_1828;
         _SafeStr_4869 = _SafeStr_4667.findChildByName("message_container") as IItemListWindow;
         _SafeStr_8471 = _SafeStr_4869.getListItemByName("message_template") as ITextWindow;
         _SafeStr_4869.removeListItem(_SafeStr_8471);
         _SafeStr_8546 = _SafeStr_4869.getListItemByName("habbicon_template") as _SafeCls_1828;
         _SafeStr_4869.removeListItem(_SafeStr_8546);
         _SafeStr_9690 = _SafeStr_4667.findChildByName("spaced_message_container") as IItemListWindow;
         _userName = _SafeStr_4667.findChildByName("user_name") as ILabelWindow;
         var _loc3_:_SafeCls_2270 = _SafeStr_4667.findChildByName("user_avatar") as _SafeCls_2270;
         _SafeStr_6125 = _loc3_.parent;
         _avatarWidget = _loc3_.widget as _SafeCls_2592;
         _SafeStr_5780 = _SafeStr_4667.findChildByName("bubble_wrapper");
         _postTime = _SafeCls_2270(_SafeStr_4667.findChildByName("post_time")).widget as _SafeCls_3145;
         _offline = _SafeStr_4667.findChildByName("offline_placeholder") as IRegionWindow;
         _offline.height = 0;
         _arrowPoint = _SafeStr_4667.findChildByName("arrow_point") as IStaticBitmapWrapperWindow;
         _SafeStr_4667.findChildByName("message_region").setParamFlag(1,false);
         _SafeStr_4667.procedure = rootProcedure;
         userName = String(USER_NAME_DEFAULT.value);
         figure = String(FIGURE_DEFAULT.value);
         setMessages(getMessagesFromProperty(String(MESSAGE_DEFAULT.value)));
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         _SafeStr_4738.setParamFlag(147456);
         _SafeStr_4667.width = _SafeStr_4738.width;
      }
      
      public static function getMessagesFromProperty(param1:String) : Array
      {
         var _loc2_:Array = param1.split("\t");
         if(_loc2_.length == 1 && _loc2_[0] == "")
         {
            return [];
         }
         return _loc2_;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
            HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
            if(_SafeStr_4738 != null)
            {
               _SafeStr_4738.rootWindow = null;
               _SafeStr_4738 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(FLIPPED_DEFAULT.withValue(flipped));
         _loc1_.push(USER_NAME_DEFAULT.withValue(userName));
         _loc1_.push(FIGURE_DEFAULT.withValue(figure));
         _loc1_.push(MESSAGE_DEFAULT.withValue(getSerializedMessages().join("\t")));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "illumina_chat_bubble:flipped":
                  flipped = Boolean(_loc2_.value);
                  break;
               case "illumina_chat_bubble:user_name":
                  userName = String(_loc2_.value);
                  break;
               case "illumina_chat_bubble:figure":
                  figure = String(_loc2_.value);
                  break;
               case "illumina_chat_bubble:message":
                  setMessages(getMessagesFromProperty(String(_loc2_.value)));
            }
         }
      }
      
      public function get flipped() : Boolean
      {
         return _SafeStr_6072;
      }
      
      public function set flipped(param1:Boolean) : void
      {
         if(_SafeStr_6072 == param1)
         {
            return;
         }
         _SafeStr_6072 = param1;
         refresh();
      }
      
      public function get userName() : String
      {
         return _userName.caption.slice(0,-1);
      }
      
      public function set userName(param1:String) : void
      {
         _userName.caption = param1 + ":";
      }
      
      public function get userId() : int
      {
         return _avatarWidget.userId;
      }
      
      public function set userId(param1:int) : void
      {
         _avatarWidget.userId = param1;
      }
      
      public function get figure() : String
      {
         return _avatarWidget.figure;
      }
      
      public function set figure(param1:String) : void
      {
         _avatarWidget.figure = param1;
      }
      
      public function get timeStamp() : Number
      {
         return _postTime.timeStamp;
      }
      
      public function set timeStamp(param1:Number) : void
      {
         _postTime.timeStamp = param1;
      }
      
      public function set friendOnlineStatus(param1:Boolean) : void
      {
         _offline.height = !param1 ? 16 : 0;
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_1728 = null;
         var _loc4_:ITextWindow = null;
         if(_SafeStr_6595)
         {
            return;
         }
         _SafeStr_6595 = true;
         _SafeStr_4667.limits.minWidth = _SafeStr_4667.width;
         _SafeStr_4667.limits.maxWidth = _SafeStr_4667.width;
         _SafeStr_4667.height = _SafeStr_5780.bottom;
         _SafeStr_5780.width = _SafeStr_4667.width - _SafeStr_6125.width;
         var _loc3_:int = _SafeStr_5780.width / RESIZING_OFFSETS;
         if(_loc3_ != _SafeStr_8931)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_4869.numListItems)
            {
               _loc1_ = _SafeStr_4869.getListItemAt(_loc2_);
               _loc4_ = _loc1_ as ITextWindow;
               if(_loc4_ != null)
               {
                  _loc4_.width = _SafeStr_5780.width - 5;
               }
               else
               {
                  _loc1_.width = 80;
                  _loc1_.height = 80;
               }
               _loc2_ += 1;
            }
            _SafeStr_8931 = _loc3_;
         }
         _SafeStr_4869.width = _SafeStr_5780.width;
         _SafeStr_9690.width = _SafeStr_5780.width;
         _avatarWidget.direction = _SafeStr_6072 ? 4 : 2;
         if(_SafeStr_6072)
         {
            _SafeStr_6125.x = _SafeStr_4667.width - _SafeStr_6125.width;
            _arrowPoint.zoomX = 1;
            _arrowPoint.x = _SafeStr_6125.x;
            _SafeStr_5780.x = 0;
         }
         else
         {
            _SafeStr_6125.x = 0;
            _arrowPoint.zoomX = -1;
            _arrowPoint.x = _SafeStr_6125.right - _arrowPoint.width;
            _SafeStr_5780.x = _SafeStr_6125.right;
         }
         _SafeStr_4667.limits.setEmpty();
         _arrowPoint.invalidate();
         _SafeStr_6595 = false;
      }
      
      private function rootProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         switch(param1.type)
         {
            case "WE_RESIZED":
               refresh();
               break;
            case "WE_CHILD_RESIZED":
               refresh();
               break;
            case "WME_CLICK":
               if(userId > 0 && param2.name == "user_name_region")
               {
                  _windowManager.communication.connection.send(new _SafeCls_2154(userId));
               }
         }
      }
      
      public function get numMessages() : int
      {
         return _messages.length;
      }
      
      public function getMessage(param1:int) : _SafeCls_2676
      {
         return _messages[param1];
      }
      
      public function setMessage(param1:int, param2:*) : void
      {
         var _loc4_:_SafeCls_1728 = null;
         var _loc5_:_SafeCls_2676 = normalizeMessage(param2);
         while(param1 >= numMessages)
         {
            _messages.push(_SafeCls_2676.text(""));
            _SafeStr_4869.addListItem(createMessageWindow(_messages[_messages.length - 1]));
            _SafeStr_5683.push(0);
         }
         var _loc6_:int = int(_SafeStr_5683[param1]);
         var _loc3_:_SafeCls_2676 = _messages[param1];
         _messages[param1] = _loc5_;
         if(_loc3_.type != _loc5_.type)
         {
            _loc4_ = _SafeStr_4869.removeListItemAt(param1);
            _loc4_.dispose();
            _SafeStr_4869.addListItemAt(createMessageWindow(_loc5_),param1);
         }
         else
         {
            updateMessageWindow(param1,_loc5_);
         }
         setAwaitingConfirmationId(param1,_loc6_);
      }
      
      public function appendMessage(param1:*, param2:Boolean = false, param3:int = 0) : void
      {
         var _loc5_:int = 0;
         var _loc4_:_SafeCls_2676 = normalizeMessage(param1);
         if(param2)
         {
            _loc5_ = 0;
            _messages.splice(_loc5_,0,_loc4_);
            _SafeStr_4869.addListItemAt(createMessageWindow(_loc4_),0);
            _SafeStr_5683.splice(_loc5_,0,param3);
         }
         else
         {
            _loc5_ = numMessages;
            _messages.push(_loc4_);
            _SafeStr_4869.addListItem(createMessageWindow(_loc4_));
            _SafeStr_5683.push(param3);
         }
         setAwaitingConfirmationId(_loc5_,param3);
      }
      
      private function setMessages(param1:Array) : void
      {
         disposeMessageWindows();
         _messages.length = 0;
         _SafeStr_5683.length = 0;
         for each(var _loc2_ in param1)
         {
            appendMessage(_SafeCls_2676.text(_loc2_));
         }
      }
      
      public function getMessages() : Array
      {
         return getSerializedMessages();
      }
      
      private function getSerializedMessages() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_2676 = null;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < numMessages)
         {
            _loc3_ = getMessage(_loc2_);
            _loc1_.push(_loc3_.type == 0 ? _loc3_.textValue : "");
            _loc2_ += 1;
         }
         return _loc1_;
      }
      
      public function setAwaitingConfirmationId(param1:int, param2:int) : void
      {
         applyConfirmationVisual(param1,param2);
         _SafeStr_5683[param1] = param2;
      }
      
      public function clearAwaitingConfirmationId(param1:int) : void
      {
         applyConfirmationVisual(param1,0);
         _SafeStr_5683[param1] = 0;
      }
      
      public function getAwaitingConfirmationId(param1:int) : int
      {
         return _SafeStr_5683[param1];
      }
      
      private function createMessageWindow(param1:_SafeCls_2676) : _SafeCls_1728
      {
         if(param1.type == 1)
         {
            return createHabbiconMessage(param1);
         }
         var _loc2_:ITextWindow = _SafeStr_8471.clone() as ITextWindow;
         _loc2_.caption = param1.textValue;
         return _loc2_;
      }
      
      private function normalizeMessage(param1:*) : _SafeCls_2676
      {
         if(param1 is _SafeCls_2676)
         {
            return param1 as _SafeCls_2676;
         }
         return _SafeCls_2676.text(param1 == null ? "" : String(param1));
      }
      
      private function createHabbiconMessage(param1:_SafeCls_2676) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1828 = _SafeStr_8546.clone() as _SafeCls_1828;
         _loc2_.visible = true;
         _loc2_.width = 80;
         _loc2_.height = 80;
         renderHabbicon(_loc2_,param1.habbiconId);
         return _loc2_;
      }
      
      private function updateMessageWindow(param1:int, param2:_SafeCls_2676) : void
      {
         var _loc3_:_SafeCls_1728 = _SafeStr_4869.getListItemAt(param1);
         if(param2.type == 1)
         {
            renderHabbicon(_loc3_ as _SafeCls_1828,param2.habbiconId);
         }
         else
         {
            _loc3_.caption = param2.textValue;
         }
      }
      
      private function renderHabbicon(param1:_SafeCls_1828, param2:int) : void
      {
         param1.width = 80;
         param1.height = 80;
         var _loc3_:_SafeCls_2133 = param1.findChildByName("habbicon_bitmap") as _SafeCls_2133;
         _loc3_.disposesBitmap = true;
         _loc3_.bitmap = createHabbiconBitmap(param2);
      }
      
      private function createHabbiconBitmap(param1:int) : BitmapData
      {
         var _loc4_:Matrix = null;
         var _loc3_:BitmapData = new BitmapData(80,80,true,0);
         var _loc2_:BitmapData = HabbiconAssetManager.getPreviewBitmap(param1,false);
         if(_loc2_ == null)
         {
            if(!_SafeStr_7758)
            {
               HabbiconAssetManager.addEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
               _SafeStr_7758 = true;
            }
            return _loc3_;
         }
         _loc4_ = new Matrix();
         if(shouldMirrorHabbicon(param1))
         {
            _loc4_.scale(-2,2);
            _loc4_.translate(_loc2_.width * 2,0);
         }
         else
         {
            _loc4_.scale(2,2);
         }
         _loc3_.draw(_loc2_,_loc4_,null,null,null,false);
         return _loc3_;
      }
      
      private function shouldMirrorHabbicon(param1:int) : Boolean
      {
         var _loc3_:int = _SafeStr_6072 ? -1 : 1;
         var _loc2_:int = HabbiconAssetManager.getDirection(param1);
         return _loc3_ != 0 && _loc2_ != 0 && _loc3_ != _loc2_;
      }
      
      private function onHabbiconAssetsLoaded(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_2676 = null;
         HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
         _SafeStr_7758 = false;
         if(_disposed)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < numMessages)
         {
            _loc3_ = _messages[_loc2_];
            if(_loc3_.type == 1)
            {
               renderHabbicon(_SafeStr_4869.getListItemAt(_loc2_) as _SafeCls_1828,_loc3_.habbiconId);
            }
            _loc2_ += 1;
         }
      }
      
      private function applyConfirmationVisual(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_1728 = _SafeStr_4869.getListItemAt(param1);
         var _loc5_:ITextWindow = _loc3_ as ITextWindow;
         var _loc4_:Number = param2 > 0 ? 0.45 : 1;
         if(_loc5_ != null)
         {
            _loc5_.textColor = param2 > 0 ? 9079434 : 0;
         }
         else
         {
            _loc3_.blend = _loc4_;
            (_loc3_ as _SafeCls_1828).findChildByName("habbicon_bitmap").blend = _loc4_;
         }
      }
      
      private function disposeMessageWindows() : void
      {
         var _loc1_:_SafeCls_1728 = null;
         while(_SafeStr_4869.numListItems > 0)
         {
            _loc1_ = _SafeStr_4869.removeListItemAt(0);
            _loc1_.dispose();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2676 = "_-4r"
 * @identifier _SafeCls_3145 = "_-q1G"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_4869 = "_-w1r"
 * @identifier _SafeStr_5683 = "_-9b"
 * @identifier _SafeStr_5780 = "_-cw"
 * @identifier _SafeStr_6072 = "_-M1R"
 * @identifier _SafeStr_6125 = "_-Y1l"
 * @identifier _SafeStr_6595 = "_-O2D"
 * @identifier _SafeStr_7758 = "_-Y2W"
 * @identifier _SafeStr_8471 = "_-bO"
 * @identifier _SafeStr_8546 = "_-LK"
 * @identifier _SafeStr_8931 = "_-w3"
 * @identifier _SafeStr_9690 = "_-S2r"
 * @identifier _SafeStr_10517 = "_-t1Q"
 * @identifier _SafeStr_10576 = "_-A2T"
 * @identifier _SafeStr_10644 = "_-52F"
 * @identifier _SafeStr_11129 = "_-97"
 */
