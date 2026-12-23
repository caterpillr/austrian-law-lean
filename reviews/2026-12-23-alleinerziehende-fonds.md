# Review 23. 12. 2026: `UFGAE/Beguenstigte.lean` (B), `UFGAE/Zuwendung.lean` (Z), `Fragen/Alleinerziehende.lean` (F)

## Klasse 1: falsches Ergebnis

1. B 114 (Docstring 108–109): `k.behinderungNachgewiesen && … && decide (alter < 25)`. § 2 Z 2 begrenzt mit „spätestens vor Vollendung des 25. Lebensjahres“ den **Eintritt** der Behinderung („eingetretenen Behinderung“), nicht die Dauer der Kindeseigenschaft. Kind, mit 10 Jahren behindert, heute 26: Gesetz Kind, Modell `nein`. Die 25 gehört in die Eintrittsbedingung; der Feld-Docstring B 101–102 lässt sie dort weg.
2. B 112: `k.obsorgeBeiDerPerson &&` gilt auch ab 18, wo es keine Obsorge mehr gibt. „für deren Obsorge … zuständig“ steht im Satz über die „minderjährigen Kinder“; „Die Kindeseigenschaft besteht nach der Vollendung des 18. Lebensjahres fort“ verlangt sie nicht ausdrücklich neu. Wahrheitsgemäß `false` beim 18-Jährigen ergibt `nein`.
3. B 91–106: „Kinder, Wahlkinder oder Enkelkinder“ fehlt als Voraussetzung. Ein Pflege- oder Stiefkind mit `obsorgeBeiDerPerson := true` kommt auf `.ja`.
4. B 73–79: § 4 Abs 1 Z 3 lit c nennt auch „nach den §§ 54 ff des Asylgesetzes 2005 … rechtmäßig … aufhalten“. Kein Konstruktor deckt das ab (`rechtmaessigNachNAG` nur NAG, `asylOderSchutz` nur lit d–f); es bleibt `.keiner`, also `nein`.
5. B 162–175: § 4 Abs 3 fehlt ganz, auch unter „Nicht modelliert“. „Bei Bezug einer wiederkehrenden Leistung nach Abs. 2 sowie gleichzuhaltenden … ausländischen Leistungen kann eine Zuwendung … nicht gewährt werden.“ Kind mit Waisenpension, ohne Unterhalt, Schuldner nicht greifbar: Modell `.ja`.
6. B 162–175: Weil § 4 Abs 2 Z 2 nicht modelliert ist, kann ein Waisenkind ohne Pension mangels Wartezeit `nein` bekommen (`aussichtslosSonst`/`unzumutbarSonst := .nein`), obwohl Z 2 ein eigener, alternativer Weg ist. „Nicht modelliert“ darf nicht als `nein` erscheinen.
7. B 172–175 und F 17–22: `beguenstigt` prüft § 4 Abs 1 Z 5 („die Erfordernisse gemäß § 6 erfüllt sind“) nicht, sagt aber „begünstigt im Sinn des Gesetzes“. Mit 10 000 Euro Einkommen `.ja`; F antwortet „Ja“ auf „Habe ich Anspruch“ ohne Einkommensannahme. Die Lücke steht nirgends.
8. Z 76–84: § 6 Abs 6 fehlt ganz, auch unter „Nicht modelliert“: „Die Voraussetzung gemäß Abs. 2 gilt nicht für Begünstigte …“ (ORF-Befreiung, Ausgleichszulage, Sozialhilfe, Rezeptgebührenbefreiung u. a.). Solche Personen werden trotzdem gekürzt oder auf 0 gesetzt.

## Klasse 2: falsche oder überzogene Prosa

9. B 37 (auch B 142, 144): „deren Voreinstellung `.offen` ist“. `structure Fall` hat keine Voreinstellung (B 143, 145).
10. Z 52–54 und Z 66–67: „eine künftige Anpassung wird als andere Grenze eingegeben“. `monatsbetrag`/`rohbetrag` haben keinen Grenzen-Parameter, `grenzeCent` ist fest. Nach § 6 Abs 3 („jährlich … vervielfacht“) ist die Konstante ab der ersten Anpassung nicht ersetzbar.
11. B 55: „die Aggregation über Kinder steht in `Zuwendung.lean`“. Dort gibt es keine; Z 56–57 sagt selbst „für ein Kind“.
12. B 50–51: „die Dauer des Unterhaltsverlusts“. Das Gesetz sagt „voraussichtlich dauernd außerstande ist, sich selbst den Unterhalt zu verschaffen“.
13. B 123–124: Z 5 verkürzt. Es fehlen „Gleiches gilt, wenn … nur vorübergehend außerhalb der gemeinsamen Wohneinheit“ (z. B. häusliche Gewalt) sowie „notwendigerweise … im Bundesgebiet“ bei der Zweitunterkunft. Wer dem Docstring folgt, setzt womöglich falsch `false` bzw. `true`.
14. B 104–105: liest § 7 als lose Alternativen. Der Text verlangt Unterbringung „auf Grund einer Maßnahme der Sozial- oder Behindertenhilfe oder der vollen Erziehung“; eine Pflegeperson allein genügt nach diesem Satzbau nicht.
15. B 32–33, B 189, F 27: „Zuwendung ist `nein`“ bzw. „ausgeschlossen“. § 5 Abs 3 erlaubt Zuwendungen „abweichend von § 4“. Richtig ist: nicht begünstigt nach § 4.
16. F 25–28: Frage „nur unregelmäßig“ gezahlt; „ob der Unterhalt ausreicht, ist für das Modell nicht offen“. § 4 Abs 2 Z 1 („kein Unterhalt … geleistet wird“) regelt unregelmäßige Zahlung nicht ausdrücklich. Das ist eine Lesart und als solche zu nennen.
17. F 41–43: „Nein, vom 19. Geburtstag an nicht mehr“ gilt nur ohne Behinderung nach § 2 Z 2; der Vorbehalt fehlt.

## Klasse 3: fehlende Ausnahme oder Grenztest

18. B 129: ein einziges Feld `aufenthalt`, obwohl „die alleinerziehende Person und ihr Kind“ die Z 3 erfüllen müssen. Verschiedener Status beider ist nicht ausdrückbar.
19. B 32 und 191: Befund nennt „Unterhalt oder Unterhaltsvorschuss“, `unterhalt_schlaegt_offen` beweist nur `unterhaltGeleistet`. Für `uvgGeleistet` gibt es weder Satz noch Beispiel.
20. B 214–275: keine Beispiele für die 18er-Grenze (ohne Ausbildung), Behinderung (21/25), `gewaltGlaubhaft = true`, `auslandOhneAussicht = true`, `unionsbuerger` (jede Bedingung falsch), `ausnahmeZ12`, `alleinerziehend`/`gemeinsamerHaushalt`/`hauptwohnsitz = false`, `untergebracht = true` (nur allgemeiner Satz).
21. Z 79: Die Rundungs-Lesart entscheidet über die 10-Euro-Grenze: Leistung 25000, Überschuss 48001 ergibt 1000 (gezahlt), exakt wären es 999,5 Cent (nichts). Kein Satz oder Beispiel zeigt den Unterschied, das Ergebnis ist nicht offen.
22. B 46–55, Z 50–59: unter „Nicht modelliert“ fehlen § 4 Abs 4 und 5 (Darlegung, Erklärung), § 4 Abs 6, § 5 Abs 5 (keine Anrechnung, Unterhalt bleibt) und die Befristung in § 5 Abs 1 (§ 9 Abs 2); `jahresbetrag` setzt volle zwölf Monate voraus.

## Klasse 4: Stil

23. Z 37–38: „das Beispiel … prüft die Ausnahmen“, es prüft 3 der 14 (Z 1, 4, 10); Z 180 `| _ => false` erfasst auch künftige Konstruktoren.
24. F 38–43: „am 24. 12. 2026 neunzehn Jahre alt geworden“ liegt am Stand 23. 12. 2026 in der Zukunft.

Nicht beanstandet: Vergleich `2 * leistung ≤ Überschuss` (§ 6 Abs 4 „weniger als“), `≤ grenzeCent`, `r < 1000`, 2 768 Euro, 19er-Grenze; `.offen` wird nirgends durch eine Voreinstellung zu `ja` oder `nein`.

Befund: 24 Funde
Nicht geprüft: die Angaben „0 Treffer“ zur Rechtsprechung (kein RIS-Zugriff) und die verwiesenen Normen (ASVG, FLAG, NAG, AsylG, ABGB); Lean nicht neu gebaut.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Behinderung bis 25) | Behoben: `kindGilt` prüft das Alter am Stichtag nicht mehr; das Alter bei Eintritt der Behinderung ist die Eingabe (`behinderungFruehOderBerufsausbildung`, Doc). |
| 2 (Obsorge über 18) | Nicht übernommen: Der Wortlaut bindet das Fortbestehen an dieselbe Kindeseigenschaft; die Obsorge gilt für alle drei Fälle. Im Doc steht das ausdrücklich. |
| 3 (Wahl-, Enkelkinder, Pflege) | Teilweise: Die Obsorge-Eingabe deckt die Aufzählung ab; die Unterbringung (§ 7) ist eigene Eingabe. Doc präzisiert. |
| 4 (AsylG §§ 54 ff) | Behoben: Konstruktor `rechtmaessigNachAsylG` (Z 3 lit c). |
| 5 (§ 4 Abs 3) | Behoben: Feld `waisenleistungBezogen`, Ausschluss in den Voraussetzungen, Satz `waisenleistung_schliesst_aus`. |
| 6 (§ 4 Abs 2 Z 2) | Behoben: Feld `waiseWartezeitLuecke`; die Lage wird `offen`, weil die Verknüpfung mit Abs 4 nicht gelesen ist. Nicht mehr `nein`. |
| 7 (Einkommen in § 4 Abs 1 Z 5) | Nicht als Ausschluss übernommen: § 6 Abs 4 führt bei Überschreitung zu einer gekürzten Zuwendung, nicht zum Ausschluss. Das Einkommen wirkt in `monatsbetrag`. Die Nachweispflicht ist nicht modelliert. |
| 8 (§ 6 Abs 6) | Behoben: `zuwendungMonat` mit Eingabe `befreit`, Beispiel. Die Nachweisliste ist nicht geprüft. |
| Class 2: Voreinstellung, Grenze fix | Behoben: Grenze ist Eingabe `grenze` in `monatsbetrag`/`rohbetrag`; Doc zur Voreinstellung präzisiert. |
| Class 2: Aggregation über mehrere Kinder | Doc korrigiert: nicht modelliert. |
| Class 3: Grenzen, Nicht-Modelliert | Nicht modelliert ergänzt (§ 4 Abs 4 bis 6, § 5 Abs 5, § 5 Abs 1 Befristung, Teilmonate). |
| Class 4 | Titel-Zitatform auf ‚…‘ umgestellt. |

Nicht geprüft: Die Zitate aus ASVG, FLAG, NAG, AsylG und ABGB wurden nur gegen den Normtext der Zitierung geprüft, nicht gegen die genannten Fremdgesetze selbst.

## Zweite Prüfung (23. 12. 2026): Wortlaut, ErläutRV 503 BlgNR XXVIII. GP, Lean-Aussagen, blinde Nachrechnung

Zwei unabhängige Prüfer (Claude), einer am Gesetz, einer nur an den Lean-Aussagen, eine blinde Nachrechnung von zehn
Fragen allein aus dem Gesetzestext und eine Gegenlesung an den Materialien. Dateien: `UFGAE/Beguenstigte.lean`,
`UFGAE/Zuwendung.lean`, `Fragen/Alleinerziehende.lean`.

| Klasse | Fund | Erledigung |
|---|---|---|
| 1 | Volljährige Kinder ohne Obsorge ergaben `nein` (Fund 2 oben war zu Unrecht abgelehnt; ErläutRV ‚Zu § 2‘) | Behoben: Obsorge nur bei Minderjährigen; Feld `kindWahlkindOderEnkel` (`kindGilt`, `volljaehrig_ohne_obsorge`) |
| 1 | § 4 Abs 2 Z 2 ergab `offen`, obwohl der Text das Ausbleiben anordnet | Behoben: `ja`; mit geleistetem Unterhalt `offen` (§ 4 Abs 3, als Wortlautfrage genannt) |
| 1 | 10-Euro-Grenze nach abgerundeter Kürzung: 9,995 Euro ergaben 10 Euro | Behoben: ungerundeter Wert (`monatsbetrag`) |
| 2 | Ein Aufenthaltsfeld für Elternteil und Kind | Behoben: `aufenthaltKind` |
| 2 | Kein Geltungsbeginn | Behoben: § 23, `vor_inkrafttreten_nein` |
| 2 | Doc zu § 2 Z 5 und § 4 Abs 3 verkürzt; Materialien-Spannung einseitig; Lesarten zur 10-Euro-Grenze und zur Rundung ungenannt | Behoben in den Doc-Kommentaren und Köpfen |
| 2 | Fragen: ohne Annahme zum Einkommen und zur Befreiung; ‚unregelmäßig‘ entschied eine offene Lesart; Härtefall und Behinderung nicht erwähnt | Fragen neu gefasst, eine Frage zum volljährigen Kind ergänzt |
| 3 | Fehlende Grenz- und Gegenbeispiele (18, Ausschlüsse, Wertungen, § 6 Abs 6, Aufenthalt) | Beispiele ergänzt |
| 3 | Grenzen 21 und 25 der Behinderung nur als Eingabe | Unter ‚Nicht modelliert‘ genannt |
| 4 | Gesetzeskürzel in den Titeln, Definitionssätze nicht ausgewiesen | Behoben |

Blinde Nachrechnung: neun von zehn Antworten wie im Modell. Abweichung: Kind von 18 ohne Obsorge allein aus dem Text
‚offen‘; das Modell antwortet `ja` mit den Sätzen 1 und 2 des § 2 Z 2 und den ErläutRV.

## Schlussdurchsicht (23. 12. 2026)

| Klasse | Fund | Erledigung |
|---|---|---|
| 2 | `kindGilt` ließ bei Volljährigen außer Acht, dass die Kindeseigenschaft nach § 2 Z 2 Satz 2 nur „fort“ besteht, also bis zur Volljährigkeit bestanden haben muss | Behoben: Eingabe `kindBisVolljaehrigkeit`, Satz `volljaehrig_nur_fortbestand`, Beispiel, Befund und Frage angepasst |
| 2 | Doc-Kommentare von `unterhaltGeleistet` und `uvgGeleistet` beschrieben das Gegenteil des Feldnamens | Behoben |
