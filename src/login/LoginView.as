package login
{
   import com.sulake.habbo.utils.CommunicationUtils;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.Timer;
   import onBoardingHcUi.Button;
   import onBoardingHcUi.ColouredButton;
   import onBoardingHcUi.InputField;
   import onBoardingHcUi.LoaderUI;
   
   public class LoginView extends Sprite
   {
      
      private var _context:ILoginContext;
      
      private var _SafeStr_6048:TextField;
      
      private var _SafeStr_5090:ColouredButton;
      
      private var _SafeStr_6887:ColouredButton;
      
      private var _SafeStr_6119:InputField;
      
      private var _loginAreaWidth:int = 640;
      
      private var _SafeStr_7025:InputField;
      
      private var _SafeStr_5267:Boolean;
      
      public function LoginView(param1:ILoginContext)
      {
         super();
         _context = param1;
         addEventListener("addedToStage",onAddedToStage);
         init();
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
         LoaderUI.lineUpVertically(_SafeStr_6119,-20,_SafeStr_7025);
         LoaderUI.alignAnchors(_SafeStr_6119,0,"l",_SafeStr_7025);
         LoaderUI.alignAnchors(_SafeStr_6119,0,"r",_SafeStr_5090);
         LoaderUI.lineUpHorizontallyRevers(_SafeStr_5090,20,_SafeStr_6887);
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
         _SafeStr_6119 = new InputField(_context,_loginAreaWidth,"${connection.login.email}",CommunicationUtils.readSOLString("login"),"${connection.login.missing_credentials}","");
         addChild(_SafeStr_6119);
         _SafeStr_6119.x = 0;
         _SafeStr_6119.y = 100;
         _SafeStr_7025 = new InputField(_context,_loginAreaWidth,"${connection.login.password}",CommunicationUtils.restorePassword(),"","",true);
         addChild(_SafeStr_7025);
      }
      
      public function addButtons() : void
      {
         _SafeStr_6887 = new ColouredButton("red","${generic.cancel}",new Rectangle(0,300,0,40),true,onCancel,14211288);
         addChild(_SafeStr_6887);
         _SafeStr_5090 = new ColouredButton("gfreen","${connection.login.play}",new Rectangle(0,300,0,40),true,saveOutfit,14211288);
         _SafeStr_5090.active = false;
         addChild(_SafeStr_5090);
      }
      
      private function saveOutfit(param1:Button) : void
      {
         _context.initLogin(_SafeStr_6119.text,_SafeStr_7025.text);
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
 * @identifier _SafeStr_6048 = "_-iO"
 * @identifier _SafeStr_6119 = "_-W1i"
 * @identifier _SafeStr_6887 = "_-O11"
 * @identifier _SafeStr_7025 = "_-E1R"
 */
