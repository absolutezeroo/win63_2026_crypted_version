package splash
{
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   
   public class PhotoSplashScreen extends Sprite
   {
      
      private var splashBgClass:Class;
      
      private var splashTopClass:Class;
      
      private var splashImg1:Class;
      
      private var splashImg2:Class;
      
      private var splashImg3:Class;
      
      private var splashImg4:Class;
      
      private var splashImg5:Class;
      
      private var splashImg6:Class;
      
      private var splashImg7:Class;
      
      private var splashImg8:Class;
      
      private var splashImg9:Class;
      
      private var splashImg10:Class;
      
      private var splashImg11:Class;
      
      private var splashImg12:Class;
      
      private var splashImg13:Class;
      
      private var splashImg14:Class;
      
      private var splashImg15:Class;
      
      private var splashImg16:Class;
      
      private var splashImg17:Class;
      
      private var splashImg18:Class;
      
      private var splashImg19:Class;
      
      private var splashImg20:Class;
      
      private var splashImg21:Class;
      
      private var splashImg22:Class;
      
      private var splashImg23:Class;
      
      private var splashImg24:Class;
      
      private var splashImg25:Class;
      
      private var splashImg26:Class;
      
      private var splashImg27:Class;
      
      private var splashImg28:Class;
      
      private var splashImg29:Class;
      
      private var splashImg30:Class;
      
      public function PhotoSplashScreen(param1:DisplayObjectContainer)
      {
         var _loc3_:Bitmap = null;
         splashBgClass = splash_bg_png$49f8c83a5e583b6dce651ae03f7db8a71701379620;
         splashTopClass = _SafeCls_2344;
         splashImg1 = _SafeCls_2355;
         splashImg2 = _SafeCls_2366;
         splashImg3 = _SafeCls_2368;
         splashImg4 = _SafeCls_2369;
         splashImg5 = _SafeCls_2370;
         splashImg6 = _SafeCls_2371;
         splashImg7 = _SafeCls_2372;
         splashImg8 = _SafeCls_2373;
         splashImg9 = _SafeCls_2374;
         splashImg10 = _SafeCls_2345;
         splashImg11 = _SafeCls_2346;
         splashImg12 = _SafeCls_2347;
         splashImg13 = _SafeCls_2348;
         splashImg14 = _SafeCls_2349;
         splashImg15 = _SafeCls_2350;
         splashImg16 = _SafeCls_2351;
         splashImg17 = _SafeCls_2352;
         splashImg18 = _SafeCls_2353;
         splashImg19 = _SafeCls_2354;
         splashImg20 = _SafeCls_2356;
         splashImg21 = _SafeCls_2357;
         splashImg22 = _SafeCls_2358;
         splashImg23 = _SafeCls_2359;
         splashImg24 = _SafeCls_2360;
         splashImg25 = _SafeCls_2361;
         splashImg26 = _SafeCls_2362;
         splashImg27 = _SafeCls_2363;
         splashImg28 = _SafeCls_2364;
         splashImg29 = _SafeCls_2365;
         splashImg30 = _SafeCls_2367;
         super();
         var _loc2_:Vector.<Bitmap> = new Vector.<Bitmap>(0);
         _loc3_ = new splashBgClass() as Bitmap;
         _loc2_.push(_loc3_);
         var _loc4_:Class = this["splashImg" + (int(1 + Math.floor(Math.random() * 30)))] as Class;
         if(_loc4_ != null)
         {
            _loc3_ = new _loc4_();
            _loc3_.x = 96;
            _loc3_.y = 51;
            _loc2_.push(_loc3_);
         }
         _loc3_ = new splashTopClass() as Bitmap;
         _loc2_.push(_loc3_);
         for each(_loc3_ in _loc2_)
         {
            addChild(_loc3_);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2344 = "splash_top_png$dd95dab5fe2689b3e02d0a03dfe91c5a-1212060188"
 * @identifier _SafeCls_2345 = "userphoto_10_png$968f42b8fa53e06ba6a186c903183e5f-294921202"
 * @identifier _SafeCls_2346 = "userphoto_11_png$8e348906d67132b54d191fd854eacb5d-293981041"
 * @identifier _SafeCls_2347 = "userphoto_12_png$69623c691d1000a4eb9eaa75b7400f49-297005304"
 * @identifier _SafeCls_2348 = "userphoto_13_png$da297abc1f95bb1de79e3f06fefd9ea7-295802999"
 * @identifier _SafeCls_2349 = "userphoto_14_png$230677d1340ba3d8e1f7da0c758cefc0-308249078"
 * @identifier _SafeCls_2350 = "userphoto_15_png$c4683a60506af6593491d6215b949961-307079541"
 * @identifier _SafeCls_2351 = "userphoto_16_png$ffa69e535e972da9387cb04f563f22e9-310075132"
 * @identifier _SafeCls_2352 = "userphoto_17_png$6aa813f38d0540a49bc2f417e5ac2bb1-308889211"
 * @identifier _SafeCls_2353 = "userphoto_18_png$b3931bf01534c48fdf1737270ebbae6f-308768762"
 * @identifier _SafeCls_2354 = "userphoto_19_png$7419e8aa63681bebffc9ad7884dc95ee-303372153"
 * @identifier _SafeCls_2355 = "userphoto_1_png$8d09c9d95d03c31fe3d44e2ba3cf4469-1676805176"
 * @identifier _SafeCls_2356 = "userphoto_20_png$4ea6055b6e5b0c0e4077e1efb2e0eb05-333122131"
 * @identifier _SafeCls_2357 = "userphoto_21_png$c33bd9f48e4e183959e146079efd7123-331953106"
 * @identifier _SafeCls_2358 = "userphoto_22_png$348433bf16b45083ba3459c7e5f1e880-331799377"
 * @identifier _SafeCls_2359 = "userphoto_23_png$b8a4baf43770e0dda007d72918d59d83-334807256"
 * @identifier _SafeCls_2360 = "userphoto_24_png$219f8ce6790ed25869d08ed1677c92d7-333637719"
 * @identifier _SafeCls_2361 = "userphoto_25_png$b626a8041b57c8e4e2b21238e465b071-328241622"
 * @identifier _SafeCls_2362 = "userphoto_26_png$e6a6c802cc21c7ee1c5353e1c4090184-328120661"
 * @identifier _SafeCls_2363 = "userphoto_27_png$5e694bda7deed54d19a99cfbc885743e-331132636"
 * @identifier _SafeCls_2364 = "userphoto_28_png$c089090c4c2e8229a9c592d8951f53e8-329930331"
 * @identifier _SafeCls_2365 = "userphoto_29_png$fb2add855941c18519c964bf73770103-341344218"
 * @identifier _SafeCls_2366 = "userphoto_2_png$b6e20fa8c01e62f3fc94afd112a21163-1675636151"
 * @identifier _SafeCls_2367 = "userphoto_30_png$565828cacb49a56ec83b0cd23b5965e6-359560500"
 * @identifier _SafeCls_2368 = "userphoto_3_png$a8a3ca846afbb624973ed6c11e98b15e-1670501686"
 * @identifier _SafeCls_2369 = "userphoto_4_png$b7ec0bb9ecf535aced5ff3227c648941-1670380213"
 * @identifier _SafeCls_2370 = "userphoto_5_png$ff99467ec6db10c0ba18e95b76db11c6-1673388604"
 * @identifier _SafeCls_2371 = "userphoto_6_png$4c07709864413dbbcbf229060c784d74-1672186811"
 * @identifier _SafeCls_2372 = "userphoto_7_png$219271f539cbfed2dd3d72982a366181-1683600186"
 * @identifier _SafeCls_2373 = "userphoto_8_png$e9b3eae470d7ce4e1bbdde9057d3e5d4-1683445945"
 * @identifier _SafeCls_2374 = "userphoto_9_png$79acb25ec1a3394f16822e4536566ab5-1682260032"
 */
