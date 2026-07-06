package com.sulake.core.window.components
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.iterators.ContainerIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.IMargins;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils.TextMargins;
   import flash.geom.Rectangle;
   
   public class FrameController extends ContainerController implements _SafeCls_2110
   {
      
      private static const TAG_TITLE_ELEMENT:String = "_TITLE";
      
      private static const TAG_HEADER_ELEMENT:String = "_HEADER";
      
      private static const TAG_CONTENT_ELEMENT:String = "_CONTENT";
      
      private static const TAG_SCALER_ELEMENT:String = "_SCALER";
      
      private var _SafeStr_5263:ILabelWindow;
      
      private var _header:_SafeCls_1906;
      
      private var _content:_SafeCls_1828;
      
      private var _SafeStr_4618:IMargins;
      
      private var _SafeStr_6382:Boolean = false;
      
      private var _SafeStr_6044:String = "";
      
      private var _SafeStr_8512:Function = null;
      
      public function FrameController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         param4 |= 1;
         param4 = uint(param4 & ~0x10);
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         _SafeStr_6382 = true;
         activate();
         setupScaling();
         var _loc12_:_SafeCls_1728 = findChildByName("header_button_help");
         if(_loc12_ != null)
         {
            _loc12_.procedure = helpButtonProcedure;
         }
         helpPage = _SafeStr_6044;
         menuButtonVisible = false;
      }
      
      public function get title() : ILabelWindow
      {
         return _SafeStr_5263 ? _SafeStr_5263 : (_SafeStr_5263 = ILabelWindow(findChildByTag("_TITLE")));
      }
      
      public function get header() : _SafeCls_1906
      {
         return _header ? _header : (_header = _SafeCls_1906(findChildByTag("_HEADER")));
      }
      
      public function get content() : _SafeCls_1828
      {
         return _content ? _content : (_content = _SafeCls_1828(findChildByTag("_CONTENT")));
      }
      
      public function get scaler() : IScalerWindow
      {
         return findChildByTag("_SCALER") as IScalerWindow;
      }
      
      public function get margins() : IMargins
      {
         if(!_SafeStr_4618)
         {
            _SafeStr_4618 = new TextMargins(content.left,content.top,content.right,content.bottom,marginsCallback);
         }
         return _SafeStr_4618;
      }
      
      override public function set caption(param1:String) : void
      {
         super.caption = param1;
         try
         {
            title.text = param1;
         }
         catch(e:Error)
         {
         }
      }
      
      override public function set color(param1:uint) : void
      {
         super.color = param1;
         var _loc2_:Array = [];
         groupChildrenWithTag("_COLORIZE",_loc2_);
         for each(var _loc3_ in _loc2_)
         {
            _loc3_.color = param1;
         }
      }
      
      override public function get iterator() : IIterator
      {
         return content != null && _SafeStr_6382 ? content.iterator : new ContainerIterator(this);
      }
      
      private function helpButtonProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK" && _SafeStr_6044 != "" && _SafeStr_8512 != null)
         {
            _SafeStr_8512(_SafeStr_6044);
         }
      }
      
      public function set helpButtonAction(param1:Function) : void
      {
         _SafeStr_8512 = param1;
      }
      
      override public function buildFromXML(param1:XML, param2:_SafeCls_481 = null) : Boolean
      {
         return context.getWindowParser().parseAndConstruct(param1,content,param2) != null;
      }
      
      override public function setParamFlag(param1:uint, param2:Boolean = true) : void
      {
         super.setParamFlag(param1,param2);
         setupScaling();
      }
      
      private function setupScaling() : void
      {
         var _loc1_:_SafeCls_1728 = scaler;
         var _loc2_:Boolean = testParamFlag(65536);
         var _loc3_:Boolean = testParamFlag(8192);
         var _loc4_:Boolean = testParamFlag(4096);
         if(_loc1_)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.setParamFlag(8192,true);
            }
            else
            {
               _loc1_.setParamFlag(8192,false);
            }
            if(_loc4_ || _loc2_)
            {
               _loc1_.setParamFlag(4096,true);
            }
            else
            {
               _loc1_.setParamFlag(4096,false);
            }
            _loc1_.visible = _loc3_ || _loc4_ || _loc2_;
         }
      }
      
      public function resizeToFitContent() : void
      {
         resizeToAccommodateChildren(content as WindowController);
      }
      
      private function marginsCallback(param1:IMargins) : void
      {
         var _loc2_:_SafeCls_1728 = content;
         var _loc4_:uint = _loc2_.param;
         var _loc5_:uint = uint(_loc2_.param & (0xC0 | 0x0C00));
         if(_loc5_)
         {
            _loc2_.setParamFlag(0xC0 | 0x0C00,false);
         }
         var _loc3_:uint = uint(_loc2_.param & 0xC00000);
         if(_loc3_)
         {
            _loc2_.setParamFlag(12582912,false);
         }
         _loc2_.rectangle = new Rectangle(param1.left,param1.top,param1.right - param1.left,param1.bottom - param1.top);
         if(_loc5_ || _loc3_)
         {
            _loc2_.setParamFlag(4294967295,false);
            _loc2_.setParamFlag(_loc4_,true);
         }
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         var _loc2_:Boolean = _SafeStr_4618 != null;
         _loc1_.push(new PropertyStruct("help_page",_SafeStr_6044,"String",_SafeStr_6044 != ""));
         _loc1_.push(new PropertyStruct("margin_left",content.left,"int",_loc2_));
         _loc1_.push(new PropertyStruct("margin_top",content.top,"int",_loc2_));
         _loc1_.push(new PropertyStruct("margin_right",_SafeStr_4563 - content.right,"int",_loc2_));
         _loc1_.push(new PropertyStruct("margin_bottom",_SafeStr_4567 - content.bottom,"int",_loc2_));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "help_page":
                  helpPage = _loc2_.value as String;
                  break;
               case "margin_left":
                  margins.left = _loc2_.value as int;
                  break;
               case "margin_top":
                  margins.top = _loc2_.value as int;
                  break;
               case "margin_right":
                  margins.right = _SafeStr_4563 - (_loc2_.value as int);
                  break;
               case "margin_bottom":
                  margins.bottom = _SafeStr_4567 - (_loc2_.value as int);
            }
         }
         super.properties = param1;
      }
      
      public function get helpPage() : String
      {
         return _SafeStr_6044;
      }
      
      public function set helpPage(param1:String) : void
      {
         _SafeStr_6044 = param1;
         var _loc2_:_SafeCls_1728 = findChildByName("header_button_help");
         if(_loc2_ != null)
         {
            _loc2_.visible = _SafeStr_6044 != "";
         }
      }
      
      public function get menuButton() : _SafeCls_3789
      {
         return findChildByName("header_button_menu") as _SafeCls_3789;
      }
      
      public function get menuButtonVisible() : Boolean
      {
         var _loc1_:_SafeCls_3789 = menuButton;
         return _loc1_ != null && Boolean(_loc1_.visible);
      }
      
      public function set menuButtonVisible(param1:Boolean) : *
      {
         var _loc2_:_SafeCls_3789 = menuButton;
         if(_loc2_ != null)
         {
            _loc2_.visible = param1;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1906 = "_-n"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3789 = "_-S2v"
 * @identifier _SafeStr_4563 = "_-11l"
 * @identifier _SafeStr_4567 = "_-92k"
 * @identifier _SafeStr_4618 = "_-O19"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_6044 = "_-28"
 * @identifier _SafeStr_6382 = "_-52V"
 * @identifier _SafeStr_8512 = "_-02e"
 */
