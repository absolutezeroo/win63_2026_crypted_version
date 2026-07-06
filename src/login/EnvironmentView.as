package login
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.Timer;
   import onBoardingHcUi.Button;
   import onBoardingHcUi.ColouredButton;
   import onBoardingHcUi.LoaderUI;
   
   public class EnvironmentView extends Sprite implements _SafeCls_47
   {
      
      private static const ITEMS_PER_ROW:int = 9;
      
      private static const THUMB_SIZE:int = 160;
      
      private static const THUMB_SCALE:Number = 0.5;
      
      private static const SPACING:int = 10;
      
      private static const flag_icon_de_png:Class = _SafeCls_2333;
      
      private static const flag_icon_dev_png:Class = flag_icons_dev_png$4ecad9e0c95d750ec68e30f5b66256d4230360862;
      
      private static const flag_icon_en_png:Class = _SafeCls_2334;
      
      private static const flag_icon_es_png:Class = _SafeCls_2335;
      
      private static const flag_icon_fi_png:Class = _SafeCls_2336;
      
      private static const flag_icon_fr_png:Class = _SafeCls_2337;
      
      private static const flag_icon_it_png:Class = _SafeCls_2338;
      
      private static const flag_icon_nl_png:Class = _SafeCls_2339;
      
      private static const flag_icon_pt_png:Class = _SafeCls_2340;
      
      private static const flag_icon_tr_png:Class = _SafeCls_2341;
      
      private static const flag_icon_selected_png:Class = _SafeCls_2342;
      
      private var _environmentImages:Vector.<Bitmap>;
      
      private var _context:LoginFlow;
      
      private var _SafeStr_6048:TextField;
      
      private var _SafeStr_6733:Bitmap;
      
      private var _environmentName:TextField;
      
      private var _SafeStr_5447:int = 0;
      
      private var _SafeStr_5604:Button;
      
      private var _SafeStr_7342:Button;
      
      private var _environmentImageContainers:Array = [];
      
      private var _SafeStr_6165:Bitmap;
      
      private var _spaceBetweenImages:int = 10;
      
      private var _environmentTypes:Array;
      
      private var _SafeStr_5267:Boolean;
      
      private var _SafeStr_5534:Sprite;
      
      public function EnvironmentView(param1:LoginFlow)
      {
         super();
         _context = param1;
         addEventListener("addedToStage",onAddedToStage);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         var _loc2_:Timer = new Timer(20,1);
         _loc2_.addEventListener("timerComplete",onAlignElements);
         _loc2_.start();
      }
      
      private function onAlignElements(param1:TimerEvent = null) : void
      {
         LoaderUI.alignAnchors(this,0,"c",_SafeStr_6733);
         if(_SafeStr_5604)
         {
            LoaderUI.alignAnchors(_SafeStr_6733,0,"r",_SafeStr_5604);
            LoaderUI.lineUpHorizontallyRevers(_SafeStr_5604,20,_SafeStr_7342);
         }
         else
         {
            LoaderUI.alignAnchors(_SafeStr_6733,0,"r",_SafeStr_7342);
         }
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_5604)
         {
            _SafeStr_5604.dispose();
         }
         _SafeStr_7342.dispose();
         for each(var _loc1_ in _environmentImages)
         {
         }
         _environmentImages = null;
         _context = null;
      }
      
      public function get disposed() : Boolean
      {
         return _context == null;
      }
      
      private function initEnvironmentImages() : void
      {
         _environmentTypes = _context.getProperty("live.environment.list").split("/");
         _environmentImages.push(Bitmap(new flag_icon_en_png()));
         _environmentImages.push(Bitmap(new flag_icon_pt_png()));
         _environmentImages.push(Bitmap(new flag_icon_de_png()));
         _environmentImages.push(Bitmap(new flag_icon_es_png()));
         _environmentImages.push(Bitmap(new flag_icon_fi_png()));
         _environmentImages.push(Bitmap(new flag_icon_fr_png()));
         _environmentImages.push(Bitmap(new flag_icon_it_png()));
         _environmentImages.push(Bitmap(new flag_icon_nl_png()));
         _environmentImages.push(Bitmap(new flag_icon_tr_png()));
         _environmentImages.push(Bitmap(new flag_icon_dev_png()));
      }
      
      public function init() : void
      {
         if(_SafeStr_5267)
         {
            return;
         }
         _SafeStr_5267 = true;
         _environmentImages = new Vector.<Bitmap>();
         if(_environmentTypes == null)
         {
            initEnvironmentImages();
         }
         updateEnvironment();
         initView();
      }
      
      public function updateEnvironment() : void
      {
         var _loc1_:String = _context.getProperty("environment.id");
         var _loc2_:int = _environmentTypes.indexOf(_loc1_);
         if(_loc2_ == -1)
         {
            _SafeCls_51.log("Missing environment, require hotel selection! " + _loc1_);
            _SafeStr_5447 = 0;
         }
         else
         {
            _SafeStr_5447 = _loc2_;
         }
         chooseEnvironment();
      }
      
      public function initView() : void
      {
         var _loc7_:int = 0;
         var _loc8_:Sprite = null;
         var _loc10_:Bitmap = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         addTitleField();
         _SafeStr_6733 = LoaderUI.createBalloon(640,100,0,false,995918,"none");
         _SafeStr_6733.visible = false;
         addChild(_SafeStr_6733);
         _SafeStr_5534 = new Sprite();
         addChild(_SafeStr_5534);
         _SafeStr_6165 = Bitmap(new flag_icon_selected_png());
         _SafeStr_5534.addChild(_SafeStr_6165);
         _SafeStr_5534.scaleX = _SafeStr_5534.scaleY = 0.5;
         _loc7_ = 0;
         while(_loc7_ < _environmentImages.length)
         {
            _loc8_ = new Sprite();
            _loc10_ = _environmentImages[_loc7_] as Bitmap;
            if(_loc10_ != null)
            {
               _loc8_.addChild(_loc10_);
            }
            addChild(_loc8_);
            _environmentImageContainers.push(_loc8_);
            _loc8_.name = String(_loc7_);
            _loc8_.addEventListener("click",onEnvironmentClick);
            _loc8_.scaleX = _loc8_.scaleY = 0.5;
            _loc3_ = 80;
            _loc2_ = 5;
            _loc6_ = _loc7_ % 9;
            _loc9_ = _loc7_ / 9;
            _loc4_ = _loc6_ * _loc3_ + _loc6_ * _loc2_;
            _loc5_ = _loc9_ * _loc3_ + _loc9_ * _loc2_;
            _loc8_.x = _loc4_;
            _loc8_.y = 100 + _loc5_;
            _loc7_++;
         }
         _environmentName = LoaderUI.createTextField("Title",20,16777215,false,true,false,false);
         _environmentName.width = 260;
         _environmentName.y = 300;
         addChild(_environmentName);
         _SafeStr_7342 = new ColouredButton("gfreen","${connection.login.useTicket}",new Rectangle(0,300,0,40),true,onButtonSelectToken);
         addChild(_SafeStr_7342);
         chooseEnvironment();
      }
      
      private function addTitleField() : void
      {
         if(!_SafeStr_6048)
         {
            _SafeStr_6048 = LoaderUI.createTextField("${connection.login.environment.choose}",40,16777215,false,true,false,false,"left");
            _SafeStr_6048.x = 0;
            _SafeStr_6048.y = 0;
            _SafeStr_6048.width = 500;
            _SafeStr_6048.multiline = false;
            _SafeStr_6048.thickness = 50;
            addChild(_SafeStr_6048);
         }
      }
      
      private function onEnvironmentClick(param1:Event) : void
      {
         _SafeStr_5447 = int(param1.currentTarget.name);
         chooseEnvironment();
         _context.updateEnvironment(_environmentTypes[_SafeStr_5447],true);
         onAlignElements();
      }
      
      private function chooseEnvironment() : void
      {
         var _loc1_:Sprite = _environmentImageContainers[_SafeStr_5447];
         if(_loc1_ == null)
         {
            return;
         }
         _SafeStr_5534.x = _loc1_.x - (_SafeStr_5534.width - _loc1_.width) / 2 - 1;
         _SafeStr_5534.y = _loc1_.y - (_SafeStr_5534.height - _loc1_.height) / 2 - 1;
         _SafeStr_5534.visible = true;
         if(_SafeStr_5604)
         {
            _SafeStr_5604.active = true;
         }
         updateDescription();
      }
      
      private function onButtonSelect(param1:DisplayObject) : void
      {
         _context.updateEnvironment(_environmentTypes[_SafeStr_5447],false);
         _context.showScreen(2);
      }
      
      private function onButtonSelectToken(param1:DisplayObject) : void
      {
         _context.updateEnvironment(_environmentTypes[_SafeStr_5447],false);
         _context.showScreen(4);
      }
      
      private function updateDescription() : void
      {
         var _loc1_:String = _environmentTypes[_SafeStr_5447];
         _environmentName.text = _context.getProperty("connection.info.name." + _loc1_);
      }
      
      public function get environmentId() : String
      {
         return _environmentTypes[_SafeStr_5447];
      }
      
      public function get environmentAvailable() : Boolean
      {
         var _loc1_:String = _context.getProperty("environment.id");
         return _environmentTypes.indexOf(_loc1_) > -1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_2333 = "flag_icons_de_png$3519e7823399af79589faaa3cee96686-2020219082"
 * @identifier _SafeCls_2334 = "flag_icons_en_png$62f206d3e0b39251caace22820f5dfca-2050930450"
 * @identifier _SafeCls_2335 = "flag_icons_es_png$f6418585a49305b7cf207fe8e6d0feaf-2062826133"
 * @identifier _SafeCls_2336 = "flag_icons_fi_png$7b6f20e4ffda5e4c3d7e44d14494f235-2072774672"
 * @identifier _SafeCls_2337 = "flag_icons_fr_png$308dd095634b4ae8176efee538b6b35d-2081258999"
 * @identifier _SafeCls_2338 = "flag_icons_it_png$fb726c3dfa32af815ea724e3cbb2034c-1641448600"
 * @identifier _SafeCls_2339 = "flag_icons_nl_png$551c97cad179ff1c8e43c1324052f69f-1778320773"
 * @identifier _SafeCls_2340 = "flag_icons_pt_png$8cf6d1524618dd494e900b15184ef1e0-1842909391"
 * @identifier _SafeCls_2341 = "flag_icons_tr_png$e464126c2da1fee347f1f988b4d1e8a6-1415685189"
 * @identifier _SafeCls_2342 = "flags_icon_selected_png$ace43f0f8d42e04e4b601830a6e7647d-799687450"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_5447 = "_-Mz"
 * @identifier _SafeStr_5534 = "_-52d"
 * @identifier _SafeStr_5604 = "_-Q2m"
 * @identifier _SafeStr_6048 = "_-iO"
 * @identifier _SafeStr_6165 = "_-21r"
 * @identifier _SafeStr_6733 = "_-fi"
 * @identifier _SafeStr_7342 = "_-c1e"
 */
