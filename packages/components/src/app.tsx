import { MyBuilderAnimatedLogo } from "./components/animated-logo";
import { MyBuilderLogoIcon } from "./components/logo";

function App() {
  return (
    <div className="h-screen w-screen dark:bg-black">
      <h1 className="text-sm font-mono p-4 dark:text-white">
        @mybuilder/components
      </h1>
      <div className="flex-1 flex">
        <div className="p-4 flex flex-col items-center gap-2">
          <MyBuilderAnimatedLogo size={64} />
          <div className="text-xs font-mono text-gray-500">
            MyBuilderAnimatedLogo
          </div>
        </div>
        <div className="p-4 flex flex-col items-center gap-2">
          <MyBuilderLogoIcon size={64} />
          <div className="text-xs font-mono text-gray-500">MyBuilderLogoIcon</div>
        </div>
      </div>
    </div>
  );
}

export default App;
