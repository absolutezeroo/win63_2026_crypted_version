package com.sulake.habbo.moderation
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.userclassification.UserClassificationData;
   import com.sulake.habbo.util.VisitUserUtil;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class UserClassificationCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private static var CLASSIFICATION_ROW_POOL_MAX_SIZE:int = 200;
      
      private static var CLASSIFICATION_ROW_POOL:Array = [];
      
      private var _main:ModerationManager;
      
      private var _frame:_SafeCls_2110;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _SafeStr_8681:int;
      
      private var _SafeStr_10193:Array;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6091:_SafeCls_1828;
      
      private var _SafeStr_5526:Timer;
      
      private var _SafeStr_7090:Array = [];
      
      public function UserClassificationCtrl(param1:ModerationManager, param2:int)
      {
         super();
         _main = param1;
         _SafeStr_8681 = param2;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _SafeStr_5526 = new Timer(300,1);
         _SafeStr_5526.addEventListener("timer",onResizeTimer);
         _main.messageHandler.addUserClassificationListener(this);
         _frame = _SafeCls_2110(_main.getXmlWindow("userclassification_frame"));
         _SafeStr_4652 = IItemListWindow(_frame.findChildByName("userclassification_list"));
         _SafeStr_6091 = _SafeStr_4652.getListItemAt(0) as _SafeCls_1828;
         _SafeStr_4652.removeListItems();
         _frame.procedure = onWindow;
         var _loc1_:_SafeCls_1728 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
      }
      
      public function onUserClassification(param1:int, param2:Array) : void
      {
         if(param1 != _SafeStr_8681)
         {
            return;
         }
         if(_disposed)
         {
            return;
         }
         this._SafeStr_10193 = param2;
         _frame.caption = "";
         populate();
         onResizeTimer(null);
         _frame.visible = true;
         _main.messageHandler.removeUserClassificationListener(this);
      }
      
      private function populate() : void
      {
         var _loc2_:* = null;
         var _loc1_:Boolean = true;
         for each(_loc2_ in _SafeStr_10193)
         {
            populateRoomRow(_loc2_,_loc1_);
            _loc1_ = !_loc1_;
         }
      }
      
      private function populateRoomRow(param1:UserClassificationData, param2:Boolean) : void
      {
         var _loc5_:_SafeCls_1828 = getRoomRowWindow();
         var _loc3_:uint = param2 ? 4288861930 : 4294967295;
         _loc5_.color = _loc3_;
         var _loc6_:_SafeCls_1728 = _loc5_.findChildByName("user_name_txt");
         _loc6_.caption = param1.username;
         _loc6_.color = _loc3_;
         var _loc4_:ITextWindow = ITextWindow(_loc5_.findChildByName("visit_room_txt"));
         _loc4_.color = _loc3_;
         var _loc7_:ITextWindow = ITextWindow(_loc5_.findChildByName("user_classification_txt"));
         _loc7_.text = param1.classType;
         if(!_main || !_main.isModerator)
         {
            _loc7_.visible = false;
            _loc4_.visible = false;
         }
         addClassificationRowToList(_loc5_,_SafeStr_4652);
         if(_main && _main.isModerator)
         {
            new OpenUserInfo(_frame,_main,_loc6_,param1.userId);
            new VisitUserUtil(_main,_loc4_,param1.userId);
         }
      }
      
      private function addClassificationRowToList(param1:_SafeCls_1828, param2:IItemListWindow) : void
      {
         param2.addListItem(param1);
         _SafeStr_7090.push(param1);
      }
      
      private function getRoomRowWindow() : _SafeCls_1828
      {
         if(CLASSIFICATION_ROW_POOL.length > 0)
         {
            return CLASSIFICATION_ROW_POOL.pop() as _SafeCls_1828;
         }
         return _SafeCls_1828(_SafeStr_6091.clone());
      }
      
      private function storeClassificationRowWindow(param1:_SafeCls_1828) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         var _loc2_:_SafeCls_1728 = null;
         if(CLASSIFICATION_ROW_POOL.length < CLASSIFICATION_ROW_POOL_MAX_SIZE)
         {
            _loc3_ = param1.findChildByName("user_name_txt");
            _loc3_.procedure = null;
            _loc2_ = param1.findChildByName("visit_room_txt");
            _loc2_.procedure = null;
            param1.width = _SafeStr_6091.width;
            param1.height = _SafeStr_6091.height;
            CLASSIFICATION_ROW_POOL.push(param1);
         }
         else
         {
            param1.dispose();
         }
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      private function onWindow(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_RESIZED" || param2 != _frame)
         {
            return;
         }
         if(!this._SafeStr_5526.running)
         {
            this._SafeStr_5526.reset();
            this._SafeStr_5526.start();
         }
      }
      
      private function onResizeTimer(param1:TimerEvent) : void
      {
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_4652.parent);
         var _loc5_:_SafeCls_1728 = _loc3_.getChildByName("scroller") as _SafeCls_1728;
         var _loc4_:Boolean = _SafeStr_4652.scrollableRegion.height > _SafeStr_4652.height;
         if(_loc5_.visible)
         {
            if(!_loc4_)
            {
               _loc5_.visible = false;
               _SafeStr_4652.width += 17;
            }
         }
         else if(_loc4_)
         {
            _loc5_.visible = true;
            _SafeStr_4652.width -= 17;
         }
      }
      
      public function dispose() : void
      {
         var _loc1_:* = null;
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_4652 != null)
         {
            _SafeStr_4652.removeListItems();
            _SafeStr_4652.dispose();
            _SafeStr_4652 = null;
         }
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         _main = null;
         if(_SafeStr_5526 != null)
         {
            _SafeStr_5526.stop();
            _SafeStr_5526.removeEventListener("timer",onResizeTimer);
            _SafeStr_5526 = null;
         }
         for each(_loc1_ in _SafeStr_7090)
         {
            storeClassificationRowWindow(_loc1_);
         }
         if(_SafeStr_6091 != null)
         {
            _SafeStr_6091.dispose();
            _SafeStr_6091 = null;
         }
         _SafeStr_7090 = [];
      }
      
      public function getType() : int
      {
         return 6;
      }
      
      public function getId() : String
      {
         return "" + _SafeStr_8681;
      }
      
      public function getFrame() : _SafeCls_2110
      {
         return _frame;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_5526 = "_-P2N"
 * @identifier _SafeStr_6091 = "_-O1J"
 * @identifier _SafeStr_7090 = "_-s1B"
 * @identifier _SafeStr_8681 = "_-Rd"
 * @identifier _SafeStr_10193 = "_-RS"
 */
