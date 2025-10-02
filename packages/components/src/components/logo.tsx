import * as React from "react";

export interface MyBuilderLogoIconProps extends React.SVGProps<SVGSVGElement> {
  absoluteStrokeWidth?: boolean;
  color?: string;
  size?: number | string;
  strokeWidth?: number | string;
}

export const MyBuilderLogoIcon = React.forwardRef<
  SVGSVGElement,
  MyBuilderLogoIconProps
>(({ className, size = 202, ...props }, ref) => {
  return (
    <svg
      className={className}
      fill="none"
      height={size}
      ref={ref}
      viewBox="0 0 202 202"
      width={size}
      xmlns="http://www.w3.org/2000/svg"
      {...props}
    >
      <rect width="202" height="202" fill="#1778F3" rx="20"/>
      <text x="101" y="120" textAnchor="middle" fill="white" fontSize="48" fontWeight="bold">MB</text>
    </svg>
  );
});

MyBuilderLogoIcon.displayName = "MyBuilderLogoIcon";