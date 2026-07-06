package login
{
   import com.sulake.habbo.communication.login.AvatarData;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.Sprite;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import flash.utils.Timer;
   import onBoardingHcUi.Button;
   import onBoardingHcUi.ColouredButton;
   import onBoardingHcUi.LoaderUI;
   
   public class AvatarView extends Sprite
   {
      
      private static const avatar_halo_png:Class = avatar_halo_png$cc1e05c233b433efbf6fd839e70b1dee1931638900;
      
      private static const avatar_glow_png:Class = avatar_glow_png$965e25b3511ed0cdc6a6cbb6afe6d89c1873880389;
      
      private static const placeholder_avatar:Class = placeholder_avatar_png$9c322670a9e4e9f8ed3d468b7e294fe01795728937;
      
      private var _context:ILoginContext;
      
      private var _SafeStr_6048:TextField;
      
      private var _SafeStr_5090:ColouredButton;
      
      private var _SafeStr_6887:ColouredButton;
      
      private var _SafeStr_5267:Boolean;
      
      private var _SafeStr_6662:Vector.<AvatarData>;
      
      private var _spaceBetweenImages:int = 10;
      
      private var _SafeStr_6160:String;
      
      private var _SafeStr_5285:Sprite;
      
      private var _SafeStr_6606:TextField;
      
      private var _avatarName:TextField;
      
      private var _SafeStr_5544:int;
      
      private var _avatarImages:Vector.<DisplayObjectContainer>;
      
      private var _SafeStr_5602:Bitmap;
      
      private var _avatarGlow:Bitmap;
      
      public function AvatarView(param1:ILoginContext)
      {
         super();
         _context = param1;
         init();
         addEventListener("addedToStage",onAddedToStage);
      }
      
      public function set baseUrl(param1:String) : void
      {
         _SafeStr_6160 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_5090.dispose();
         _SafeStr_6887.dispose();
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         var _loc2_:Timer = new Timer(20,1);
         _loc2_.addEventListener("timerComplete",onAlignElements);
         _loc2_.start();
      }
      
      private function onAlignElements(param1:TimerEvent) : void
      {
         LoaderUI.lineUpVerticallyRevers(_SafeStr_5090,20,_SafeStr_5285);
         LoaderUI.alignAnchors(_SafeStr_5285,0,"r",_SafeStr_5090);
         LoaderUI.lineUpHorizontallyRevers(_SafeStr_5090,20,_SafeStr_6887);
         _SafeCls_51.log("(avatar) Information panel: " + [_SafeStr_5285.x,_SafeStr_5285.y,_SafeStr_5285.width,_SafeStr_5285.height]);
      }
      
      public function init() : void
      {
         _SafeStr_5544 = 0;
         if(_SafeStr_5267)
         {
            return;
         }
         _SafeStr_5267 = true;
         _SafeStr_5285 = new Sprite();
         addChild(_SafeStr_5285);
         var _loc1_:Bitmap = LoaderUI.createBalloon(640,100,0,false,995918,"none");
         _SafeStr_5285.addChild(_loc1_);
         _SafeStr_5285.y = 180;
         _SafeStr_6606 = LoaderUI.createTextField("",18,8309486,false);
         _avatarName = LoaderUI.createTextField("",20,16777215,false,true,false,false);
         _avatarName.width = 260;
         _avatarName.x = 50;
         _SafeStr_6606.x = 50;
         _SafeStr_6606.width = 260;
         _SafeStr_5285.addChild(_SafeStr_6606);
         _SafeStr_5285.addChild(_avatarName);
         LoaderUI.lineUpVertically(_loc1_,15 - _loc1_.height,_avatarName,20,_SafeStr_6606);
         _avatarGlow = new avatar_glow_png();
         _avatarGlow.blendMode = "add";
         _avatarGlow.visible = false;
         _SafeStr_5602 = new avatar_halo_png();
         _SafeStr_5602.blendMode = "overlay";
         _SafeStr_5602.visible = false;
         addTitleField();
         addChild(_SafeStr_5602);
         addChild(_avatarGlow);
         addButtons();
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
      }
      
      private function addTitleField() : void
      {
         if(!_SafeStr_6048)
         {
            _SafeStr_6048 = LoaderUI.createTextField("${connection.login.account.choose}",40,16777215,false,true,false,false,"left");
            _SafeStr_6048.x = 0;
            _SafeStr_6048.y = 0;
            _SafeStr_6048.width = 500;
            _SafeStr_6048.multiline = false;
            _SafeStr_6048.thickness = 50;
            addChild(_SafeStr_6048);
         }
      }
      
      public function addButtons() : void
      {
         _SafeStr_6887 = new ColouredButton("red","${generic.cancel}",new Rectangle(0,300,0,40),true,onCancel,14211288);
         addChild(_SafeStr_6887);
         _SafeStr_5090 = new ColouredButton("gfreen","${connection.login.play}",new Rectangle(0,300,0,40),true,onChooseAvatar,14211288);
         _SafeStr_5090.active = false;
         addChild(_SafeStr_5090);
      }
      
      public function populateAvatars(param1:Vector.<AvatarData>) : void
      {
         var _loc4_:Loader = null;
         var _loc5_:URLRequest = null;
         var _loc3_:Sprite = null;
         var _loc8_:Bitmap = null;
         var _loc2_:int = 0;
         _avatarImages = new Vector.<DisplayObjectContainer>(0);
         _SafeStr_6662 = param1;
         var _loc6_:int = 0;
         for each(var _loc7_ in param1)
         {
            if(_loc6_ > 6)
            {
               break;
            }
            _SafeCls_51.log("Adding avatar: " + _loc7_.name);
            _loc4_ = new Loader();
            _loc4_.name = String(_loc6_);
            _loc5_ = new URLRequest(getAvatarUrl(_loc7_));
            _loc4_.load(_loc5_);
            _loc4_.contentLoaderInfo.addEventListener("complete",avatarImageLoadCompleteHandler);
            _loc4_.contentLoaderInfo.addEventListener("error",onImageError);
            _loc4_.contentLoaderInfo.addEventListener("ioError",onImageError);
            _loc4_.contentLoaderInfo.addEventListener("securityError",onImageError);
            _loc3_ = new Sprite();
            _avatarImages.push(_loc3_);
            _loc8_ = new placeholder_avatar();
            _loc3_.addChild(_loc8_);
            _loc3_.addChild(_loc4_);
            addChild(_loc3_);
            _loc3_.name = String(_loc6_);
            _loc3_.addEventListener("click",onAvatarClick);
            _loc2_ = (_loc6_ + 1) * _spaceBetweenImages + _loc6_ * 100;
            _loc3_.x = _loc2_;
            _loc3_.y = 50;
            _loc6_++;
         }
         if(param1.length > 0)
         {
            updateDescription();
            _SafeStr_5544 = 0;
            _SafeStr_5090.active = true;
            _avatarGlow.visible = true;
            _SafeStr_5602.visible = true;
            hilightAvatar(_avatarImages[_SafeStr_5544]);
         }
         else
         {
            _SafeStr_5090.active = false;
         }
      }
      
      private function onImageError(param1:ErrorEvent) : void
      {
         _SafeCls_51.log("Failed to load image " + param1.text);
      }
      
      private function onAvatarClick(param1:MouseEvent) : void
      {
         _SafeStr_5544 = int(param1.currentTarget.name);
         updateDescription();
         hilightAvatar(_avatarImages[_SafeStr_5544]);
         _SafeStr_5090.active = true;
      }
      
      private function avatarImageLoadCompleteHandler(param1:Event) : void
      {
         (param1.currentTarget as LoaderInfo).loader.parent.removeChildAt(0);
         _avatarGlow.visible = true;
         _SafeStr_5602.visible = true;
         hilightAvatar(_avatarImages[_SafeStr_5544]);
      }
      
      private function updateDescription() : void
      {
         if(_SafeStr_6662 == null || _SafeStr_6662.length == 0)
         {
            return;
         }
         var _loc1_:AvatarData = _SafeStr_6662[_SafeStr_5544];
         _avatarName.text = _loc1_.name;
         _SafeStr_6606.text = _loc1_.motto;
      }
      
      private function hilightAvatar(param1:DisplayObject) : void
      {
         var _loc2_:int = param1.x + param1.width / 2;
         var _loc3_:int = param1.y + param1.height / 2;
         _avatarGlow.x = _loc2_ - _avatarGlow.width / 2;
         _avatarGlow.y = _loc3_ - _avatarGlow.height / 2 + 15;
         _SafeStr_5602.x = _loc2_ - _SafeStr_5602.width / 2;
         _SafeStr_5602.y = _loc3_ + _SafeStr_5602.height - 40;
      }
      
      private function getAvatarUrl(param1:AvatarData) : String
      {
         var _loc3_:String = null;
         var _loc2_:String = _SafeStr_6160 + "/habbo-imaging/avatarimage?user=" + param1.name;
         if(_SafeStr_6160.indexOf("local") > -1 || _SafeStr_6160.indexOf("127.0.0.1") > -1)
         {
            _loc3_ = "s-0.g-1.d-3.h-3.a-0";
            _loc2_ = "https://www.habbo.com/habbo-imaging/avatarimage?size=m&figure=" + param1.figure + "&direction=2";
         }
         return _loc2_;
      }
      
      private function onCancel(param1:Button) : void
      {
         _context.showScreen(2);
      }
      
      private function onChooseAvatar(param1:Button) : void
      {
         var _loc2_:int = _SafeStr_5544;
         _context.loginWithAvatar(_SafeStr_6662[_loc2_]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeStr_5090 = "_-O2"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_5285 = "_-A1L"
 * @identifier _SafeStr_5544 = "_-D7"
 * @identifier _SafeStr_5602 = "_-R1r"
 * @identifier _SafeStr_6048 = "_-iO"
 * @identifier _SafeStr_6160 = "_-82h"
 * @identifier _SafeStr_6606 = "_-y1g"
 * @identifier _SafeStr_6662 = "_-bh"
 * @identifier _SafeStr_6887 = "_-O11"
 */
