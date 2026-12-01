"use client";

import { ChevronRight, Home } from "lucide-react";
import { appPath } from "@/lib/app-path";

type Crumb = { label: string; href?: string };

export default function Breadcrumbs({ items }: { items: Crumb[] }) {
  return (
    <nav className="flex items-center gap-1.5 text-sm mb-4">
      <a href={appPath("/painel")} className="text-gray-400 hover:text-gray-600 transition-colors">
        <Home size={14} />
      </a>
      {items.map((item, i) => (
        <span key={i} className="flex items-center gap-1.5">
          <ChevronRight size={12} className="text-gray-300" />
          {item.href ? (
            <a href={appPath(item.href)} className="text-gray-500 hover:text-gray-700 transition-colors">{item.label}</a>
          ) : (
            <span className="text-gray-900 dark:text-gray-100 font-medium">{item.label}</span>
          )}
        </span>
      ))}
    </nav>
  );
}
