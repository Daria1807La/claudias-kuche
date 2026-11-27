export function parseRecipe(text){
 const lines=text.split(/\r?\n/).map(x=>x.trim()).filter(Boolean);let title='',mode='',ingredients=[],steps=[],unknown=[],servings,time;
 for(let line of lines){let m=line.match(/(?:für\s*)?(\d+)\s*(?:portionen|personen|stücke)/i);if(m){servings=m[1];if(/^(?:für\s*)?\d+\s*(?:portionen|personen|stücke)\s*$/i.test(line))continue}m=line.match(/(?:gesamtzeit|zubereitungszeit)\s*:?\s*(\d+)\s*min/i);if(m){time=m[1];continue}
 let h=line.match(/^(zutaten(?:liste)?|ingredients|du brauchst|das brauchst du|für den teig|für die füllung)\s*[:–-]?\s*(.*)$/i);if(h){mode='i';line=h[2];if(!line)continue}else if(h=line.match(/^(zubereitung|anleitung|so geht.?s|so wird.?s gemacht|schritt für schritt|directions|instructions)\s*[:–-]?\s*(.*)$/i)){mode='s';line=h[2];if(!line)continue}
 const numbered=/^(?:schritt\s*)?\d+[.)]\s+/i.test(line);const qty=/^(?:[•*–-]\s*)?(?:\d|[½¼¾⅓⅔]|eine?\s|etwas\s|nach geschmack|salz\b|pfeffer\b)/i.test(line);const action=/\b(mischen|rühren|verrühren|backen|schneiden|geben|kochen|kneten|unterheben|erhitzen|braten|vermengen|vorheizen|schälen|abschmecken|hinzufügen|lassen|servieren)\b/i.test(line);
 if(numbered||action&&!qty){mode='s';steps.push(line.replace(/^(?:schritt\s*)?\d+[.)]\s*/i,''));continue}if(mode==='s'){if(steps.length&&!numbered&&!action)steps[steps.length-1]+=' '+line;else steps.push(line);continue}if(mode==='i'||qty){mode='i';ingredients.push(line.replace(/^[•*–-]\s*/,''));continue}if(!title){title=line;continue}unknown.push(line);
 }return {title,ingredients,steps,unknown,servings,time};
}
