package com.sulake.habbo.ui.widget.furniture.friendfurni
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class FriendFurniEngravingView implements _SafeCls_67, _SafeCls_47
   {
      
      private var _SafeStr_6565:StringArrayStuffData;
      
      private var _SafeStr_4549:FriendFurniEngravingWidget;
      
      private var _window:_SafeCls_1828 = null;
      
      private var _disposed:Boolean = false;
      
      public function FriendFurniEngravingView(param1:FriendFurniEngravingWidget, param2:StringArrayStuffData)
      {
         super();
         _SafeStr_4549 = param1;
         _SafeStr_6565 = param2;
      }
      
      private static function setElementImage(param1:_SafeCls_1728, param2:BitmapData, param3:int = 0, param4:int = 0, param5:int = 0) : void
      {
         var _loc9_:_SafeCls_2133 = null;
         var _loc6_:_SafeCls_1729 = null;
         if(param2 == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         if(param1.disposed)
         {
            return;
         }
         var _loc10_:int = param3 > 0 ? param3 : param1.height;
         var _loc7_:int = (param1.width - param2.width) / 2 + param4;
         var _loc8_:int = (_loc10_ - param2.height) / 2 + param5;
         if(param1 as _SafeCls_2133 != null)
         {
            _loc9_ = _SafeCls_2133(param1);
            if(_loc9_.bitmap == null || param3 > 0)
            {
               _loc9_.bitmap = new BitmapData(param1.width,_loc10_,true,0);
            }
            _loc9_.bitmap.fillRect(_loc9_.bitmap.rect,0);
            _loc9_.bitmap.copyPixels(param2,param2.rect,new Point(_loc7_,_loc8_),null,null,false);
            param1.invalidate();
         }
         else if(param1 as _SafeCls_1729 != null)
         {
            _loc6_ = _SafeCls_1729(param1);
            _loc6_.setDisplayObject(new Bitmap(param2));
         }
      }
      
      protected function get stuffData() : StringArrayStuffData
      {
         return _SafeStr_6565;
      }
      
      protected function get widget() : FriendFurniEngravingWidget
      {
         return _SafeStr_4549;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            destroyWindow();
            _SafeStr_4549 = null;
            _SafeStr_6565 = null;
            _disposed = true;
         }
      }
      
      public function open() : void
      {
         createWindow();
      }
      
      public function close() : void
      {
         destroyWindow();
      }
      
      protected function assetName() : String
      {
         throw new IllegalOperationError("Must implement in concrete view!");
      }
      
      private function createWindow() : void
      {
         var _loc2_:_SafeCls_1793 = null;
         var _loc1_:_SafeCls_1793 = null;
         if(!_window)
         {
            _window = _SafeCls_1828(widget.windowManager.buildFromXML(XML(widget.assets.getAssetByName(assetName()).content)));
            _window.procedure = windowProc;
            _window.center();
            _window.findChildByName("name_left").caption = stuffData.getValue(1);
            _window.findChildByName("name_right").caption = stuffData.getValue(2);
            _window.findChildByName("date").caption = stuffData.getValue(5);
            _loc2_ = widget.engravingWidgetHandler.container.avatarRenderManager.createAvatarImage(stuffData.getValue(3),"h",null,this);
            _loc1_ = widget.engravingWidgetHandler.container.avatarRenderManager.createAvatarImage(stuffData.getValue(4),"h",null,this);
            if(!_loc2_.isPlaceholder())
            {
               setAvatarImage("avatar_left",_loc2_.getCroppedImage("full"));
            }
            if(!_loc1_.isPlaceholder())
            {
               _loc1_.setDirection("full",4);
               setAvatarImage("avatar_right",_loc1_.getCroppedImage("full"));
            }
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc3_:_SafeCls_1793 = null;
         var _loc2_:_SafeCls_1793 = null;
         if(param1 == stuffData.getValue(3))
         {
            _loc3_ = widget.engravingWidgetHandler.container.avatarRenderManager.createAvatarImage(stuffData.getValue(3),"h",null,this);
            setAvatarImage("avatar_left",_loc3_.getCroppedImage("full"));
         }
         if(param1 == stuffData.getValue(4))
         {
            _loc2_ = widget.engravingWidgetHandler.container.avatarRenderManager.createAvatarImage(stuffData.getValue(4),"h",null,this);
            _loc2_.setDirection("full",4);
            setAvatarImage("avatar_right",_loc2_.getCroppedImage("full"));
         }
      }
      
      private function setAvatarImage(param1:String, param2:BitmapData) : void
      {
         var _loc3_:_SafeCls_2133 = _SafeCls_2133(_window.findChildByName(param1));
         setElementImage(_loc3_,param2,0,0,0);
      }
      
      private function destroyWindow() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function windowProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            var _loc3_:String = param2.name;
            if("header_button_close" === _loc3_)
            {
               widget.close(widget.stuffId);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_6565 = "_-C1q"
 */
