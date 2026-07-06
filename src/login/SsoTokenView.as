package login
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.Timer;
   import onBoardingHcUi.Button;
   import onBoardingHcUi.ColouredButton;
   import onBoardingHcUi.InputField;
   import onBoardingHcUi.LoaderUI;
   
   public class SsoTokenView extends Sprite
   {
      
      private var _context:LoginFlow;
      
      private var _SafeStr_6048:TextField;
      
      private var _SafeStr_5090:ColouredButton;
      
      private var _SafeStr_6887:ColouredButton;
      
      private var _loginAreaWidth:int = 640;
      
      private var _SafeStr_5640:InputField;
      
      private var _SafeStr_5267:Boolean;
      
      public function SsoTokenView(param1:LoginFlow)
      {
         super();
         _context = param1;
         addEventListener("addedToStage",onAddedToStage);
         init();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5640)
         {
            _SafeStr_5640.removeEventListener("change",onInputChange);
         }
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         var _loc2_:Timer = new Timer(20,1);
         _loc2_.addEventListener("timerComplete",onAlignElements);
         _loc2_.start();
      }
      
      private function onAlignElements(param1:TimerEvent) : void
      {
         LoaderUI.alignAnchors(_SafeStr_5640,0,"r",_SafeStr_5090);
         LoaderUI.alignAnchors(_SafeStr_5090,-20 - _SafeStr_6887.width,"l",_SafeStr_6887);
         _SafeCls_51.log("(login) Buttons: " + [_SafeStr_5090.x,_SafeStr_5090.y,_SafeStr_6887.x,_SafeStr_6887.y]);
      }
      
      public function init() : void
      {
         if(_SafeStr_5267)
         {
            return;
         }
         _SafeStr_5267 = true;
         addTitleField();
         addInputFields();
         addButtons();
      }
      
      private function addTitleField() : void
      {
         if(!_SafeStr_6048)
         {
            _SafeStr_6048 = LoaderUI.createTextField("${connection.login.title}",40,16777215,false,true,false,false,"left");
            _SafeStr_6048.x = 0;
            _SafeStr_6048.y = 0;
            _SafeStr_6048.width = 500;
            _SafeStr_6048.multiline = false;
            _SafeStr_6048.thickness = 50;
            addChild(_SafeStr_6048);
         }
      }
      
      private function addInputFields() : void
      {
         _SafeStr_5640 = new InputField(_context,_loginAreaWidth,"${connection.login.code.prompt}","","${connection.login.useTicket}","",true);
         addChild(_SafeStr_5640);
         _SafeStr_5640.addEventListener("change",onInputChange);
         _SafeStr_5640.addEventListener("keyDown",onInputKeyboardEvent);
         _SafeStr_5640.x = 0;
         _SafeStr_5640.y = 100;
      }
      
      private function onInputKeyboardEvent(param1:KeyboardEvent) : void
      {
         if(param1.charCode == 13)
         {
            if(_SafeStr_5090 && _SafeStr_5090.active)
            {
               onLogin(null);
            }
         }
      }
      
      private function onInputChange(param1:Event) : void
      {
         var _loc2_:Vector.<String> = new Vector.<String>();
         if(validateToken(_loc2_))
         {
            _context.updateEnvironment(_loc2_[0],true);
            _SafeStr_5090.active = true;
         }
         else
         {
            _SafeStr_5090.active = false;
         }
      }
      
      public function addButtons() : void
      {
         _SafeStr_6887 = new ColouredButton("red","${generic.cancel}",new Rectangle(0,300,0,40),true,onCancel,14211288);
         addChild(_SafeStr_6887);
         _SafeStr_5090 = new ColouredButton("gfreen","${connection.login.play}",new Rectangle(0,300,0,40),true,onLogin,14211288);
         _SafeStr_5090.active = false;
         addChild(_SafeStr_5090);
      }
      
      private function onLogin(param1:Button) : void
      {
         var _loc2_:Vector.<String> = new Vector.<String>();
         if(validateToken(_loc2_))
         {
            _context.initLoginWithSsoToken(_loc2_[0],_loc2_[1] + "." + _loc2_[2]);
         }
         else
         {
            _SafeStr_5090.active = false;
         }
      }
      
      private function validateToken(param1:Vector.<String>) : Boolean
      {
         var _loc4_:String = _SafeStr_5640.text;
         if(!_loc4_)
         {
            return false;
         }
         if(_loc4_.length == 0)
         {
            return false;
         }
         var _loc3_:Array = _loc4_.split(".");
         if(_loc3_.length != 3 && _loc3_.length != 4)
         {
            return false;
         }
         var _loc2_:String = String(_loc3_[0]).replace("hh","");
         _loc2_ = _loc2_.replace("br","pt");
         _loc2_ = _loc2_.replace("us","en");
         param1.push(_loc2_);
         param1.push(_loc3_[1]);
         param1.push(_loc3_[2]);
         return true;
      }
      
      private function onCancel(param1:Button) : void
      {
         _context.showScreen(1);
      }
      
      public function ready() : void
      {
         if(_SafeStr_5090 != false)
         {
            _SafeStr_5090.active = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeStr_5090 = "_-O2"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_5640 = "_-L1Z"
 * @identifier _SafeStr_6048 = "_-iO"
 * @identifier _SafeStr_6887 = "_-O11"
 */
