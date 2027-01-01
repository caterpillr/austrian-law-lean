import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VfGG.Geldentschaedigung

/-!
# Ruhebezug, Zulagen, Pensionsbeitrag und Hinterbliebenenversorgung der Mitglieder des Verfassungsgerichtshofes (§§ 5b bis 5h VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 5b (`NOR40147796`), § 5c (`NOR40147797`),
§ 5e (`NOR40147798`), § 5f (`NOR40072836`), § 5g (`NOR40067175`), § 5h (`NOR40163054`). Ein § 5d ist im RIS nicht verzeichnet; auch § 5 liegt nicht im Paket
(§ 5b Abs 1 Satz 2 verweist auf den Weiterbezug nach § 5 Abs 1).

Das Modul erfasst die Rechenregeln: den Beginn des Ruhebezuges (Monatserster nach dem Antrag, frühestens nach dem Weiterbezug), die Bemessung
(Ruhegenussbemessungsgrundlage 80 vH der Entschädigung der weiteren Mitglieder; nach acht Jahren 40 vH davon, je weiteres volles Jahr 5 vH, je restlichen
vollen Monat 0,417 vH), den Ausschluss bei Enthebung nach § 10 Abs 1 lit b und c, die Kürzung bei Amtsenthebung vor dem 65. Lebensjahr (0,28
Prozentpunkte je Monat bis zum Ablauf des Geburtsmonats des 65. Lebensjahres) mit der Untergrenze von 40 vH, die Zulagen der Funktionsträger (8 vH des
Differenzbetrages je volles Jahr, höchstens 80 vH), den Pensionsbeitrag (22,79 vH, Verzicht), die Versorgung der Hinterbliebenen und den erhöhten Beitrag
(um 5,7 Prozentpunkte bis zu 150 vH der Höchstbeitragsgrundlage). Die Entschädigungsstufen stehen in `AustrianLawLean.VfGG.Geldentschaedigung`,
die Gesamtgrenze (§ 5i) in `AustrianLawLean.VfGG.Bezugsgrenze`; die Enthebungsgründe nennt `AustrianLawLean.VfGG.Enthebung`. Prozentsätze rechnet das Modell in
Tausendstel eines vH (`Milli`: 1 vH = 1000, 0,417 vH = 417), Beträge in ganzen Cent mit Abrundung (Annahme).

Zitate:
* **§ 5b VfGG:**
  * § 5b Abs 1 Satz 1: „Den Mitgliedern des Verfassungsgerichtshofes ist auf ihren Antrag nach Beendigung ihrer Amtstätigkeit ein monatlicher Ruhebezug zuzuerkennen.“
  * § 5b Abs 1 Satz 2: „Der Ruhebezug gebührt von dem auf den Antrag folgenden Monatsersten an, frühestens jedoch nach Ablauf der Zeit, für die nach § 5 Abs. 1 die Geldentschädigung weiterbezogen wird.“
  * § 5b Abs 2 Satz 1: „Für den Ruhebezug gelten die pensionsrechtlichen Bestimmungen für öffentlich-rechtliche Bundesbedienstete mit den Maßgaben sinngemäß, dass kein Anspruch auf Ruhebezug besteht, wenn die Amtstätigkeit infolge eines der im § 10 Abs. 1 lit. b und c genannten Gründe endet, dass die Ruhegenussbemessungsgrundlage 80 vH der im § 4 Abs. 1 Z 3 festgesetzten Geldentschädigung beträgt, dass nach Vollendung von acht Jahren der Amtstätigkeit 40 vH der Ruhegenussbemessungsgrundlage gebühren und dass sich der Ruhebezug für jedes weitere volle Jahr der Amtstätigkeit um 5 vH und für jeden restlichen vollen Monat der Amtstätigkeit um 0,417 vH der Ruhegenussbemessungsgrundlage erhöht.“
  * § 5b Abs 2 Satz 2: „§ 5 Abs. 2 des Pensionsgesetzes 1965, BGBl. Nr. 340/1965, ist mit den Maßgaben anzuwenden, dass“
  * § 5b Abs 2 Z 1: „anstelle der Versetzung in den Ruhestand die Amtsenthebung vor dem vollendeten 65. Lebensjahr nach § 10 Abs. 1 lit. a oder d dieses Bundesgesetzes zu treten hat und“
  * § 5b Abs 2 Z 2: „die Ruhegenussbemessungsgrundlage von 80% für jeden Monat, der zwischen dem Zeitpunkt der Amtsenthebung und dem Ablauf des Monats liegt, in dem das Mitglied sein 65. Lebensjahr vollendet haben wird, um 0,28 Prozentpunkte zu kürzen ist.“
  * § 5b Abs 2 Schlussteil Satz 1: „Der Ruhebezug darf 40% der Ruhegenussbemessungsgrundlage nicht unterschreiten.“
  * § 5b Abs 2 Schlussteil Satz 2: „Auf das nach Z 1 und 2 jeweils in Betracht kommende Lebensjahr ist § 236c Abs. 1 des Beamten-Dienstrechtsgesetzes 1979, BGBl. Nr. 333/1979, anzuwenden.“
  * § 5b Abs 2 Schlussteil Satz 3: „Die bis 31. Dezember 2003 nach der bis zu diesem Tag geltenden Rechtslage erworbenen Anwartschaften bleiben unberührt.“
  * § 5b Abs 3 Satz 1: „Abschnitt XIII des Pensionsgesetzes 1965 ist mit den Maßgaben anzuwenden, dass“
  * § 5b Abs 3 Z 1: „an die Stelle der ruhegenussfähigen Gesamtdienstzeit nach § 99 die Dauer der Amtstätigkeit tritt und“
  * § 5b Abs 3 Z 2: „der Pensionsbemessung und dem Pensionskonto nach dem Allgemeinen Pensionsgesetz (APG), BGBl. I Nr. 142/2004, nur die Zeit der Amtstätigkeit zugrunde zu legen ist.“
  * § 5b Abs 4: „Auf den nach § 5e zu entrichtenden Beitrag ist § 12 Abs. 4 und 5 des Bezügegesetzes, BGBl. Nr. 273/1972, anzuwenden.“
  * § 5b Abs 5 Satz 1: „Auf Mitglieder, deren Amtstätigkeit nach dem 31. Dezember 2004 beginnt, sind die pensionsrechtlichen Vorschriften dieses Bundesgesetzes nicht anzuwenden.“
  * § 5b Abs 5 Satz 2: „An deren Stelle treten die pensionsrechtlichen Bestimmungen des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, und des APG.“
* **§ 5c VfGG:**
  * § 5c Abs 1 Satz 1: „Jenen Mitgliedern, die die Funktion des Präsidenten, des Vizepräsidenten oder eines ständigen Referenten ausgeübt haben, gebühren zu dem Ruhebezug Zulagen.“
  * § 5c Abs 1 Satz 2: „Die Zulage beträgt für jedes volle Jahr, in dem eine dieser Funktionen ausgeübt wurde, 8 vH des Differenzbetrages zwischen der Geldentschädigung nach § 4 Abs. 1 Z 1 und 2 und der Geldentschädigung nach § 4 Abs. 1 Z 3, höchstens jedoch 80 vH des der höchsten innegehabten Funktion entsprechenden Differenzbetrages.“
  * § 5c Abs 1 Satz 3: „Für die höhere Funktion nicht zur Auswirkung gelangende Zeiten sind dabei der Dauer der nächst niedrigeren innegehabten Funktion zuzurechnen.“
  * § 5c Abs 1 Satz 4: „Im Fall einer Kürzung der Ruhegenussbemessungsgrundlage nach § 5b Abs. 2 letzter Satz ist das im zweiten Satz festgelegte Höchstausmaß der Zulage entsprechend zu kürzen.“
  * § 5c Abs 2: „Hat das Mitglied noch keinen Anspruch auf Ruhebezug im Sinne des § 5b erworben, jedoch zumindest drei Jahre Funktionen nach Abs. 1 innegehabt, so ist ihm auf Antrag ein monatlicher Ruhebezug in Höhe der Zulage zuzuerkennen.“
* **§ 5e VfGG:**
  * § 5e Satz 1: „Das Mitglied kann auf die Anwartschaft auf Ruhebezug nach § 5b, auf die Anwartschaft auf Zulage nach § 5c oder auf beide Anwartschaften verzichten.“
  * § 5e Satz 2: „Soweit ein solcher Verzicht nicht ausgesprochen wurde, hat das Mitglied 22,79% der jeweils gebührenden Geldentschädigung oder im Fall des Teilverzichtes von dem entsprechenden Teil der Geldentschädigung sowie von den Sonderzahlungen im Abzugsweg zu entrichten.“
  * § 5e Satz 3: „Ein Widerruf des Verzichts ist unzulässig.“
* **§ 5f VfGG:**
  * § 5f Satz 1: „Stirbt ein Mitglied des Verfassungsgerichtshofes während der Amtstätigkeit oder stirbt der Empfänger eines Ruhebezuges gemäß § 5b, erhalten seine Hinterbliebenen eine Versorgung.“
  * § 5f Satz 2: „Auf die Versorgung sind die für Bundesbeamte und ihre Hinterbliebenen geltenden gleichartigen Bestimmungen anzuwenden.“
  * § 5f Satz 3: „Der Bemessung der Versorgungsleistungen sind der Ruhebezug nach § 5b und die Zulage nach § 5c zugrunde zu legen.“
  * § 5f Satz 4: „Den Hinterbliebenen eines verstorbenen Mitglieds oder Empfängers eines Ruhebezuges nach § 5b kann ein Sterbekostenbeitrag unter Anwendung der für Bundesbeamte und ihre Hinterbliebenen geltenden gleichartigen Bestimmungen gewährt werden.“
* **§ 5g VfGG:**
  * § 5g: „Die §§ 5b bis 5f sind auch auf ehemalige Mitglieder des Verfassungsgerichtshofes und auf deren Hinterbliebene anzuwenden.“
* **§ 5h VfGG:**
  * § 5h Satz 1: „Die Bestimmungen über den Beitrag gemäß § 13a des Pensionsgesetzes 1965, BGBl. Nr. 340/1965, sind mit folgenden Maßgaben anzuwenden:“
  * § 5h Z 1: „An die Stelle des Ausdrucks „monatlich wiederkehrende Geldleistungen nach diesem Bundesgesetz“ tritt der Ausdruck „Ruhe(Versorgungs)bezüge nach den §§ 5b bis 5g dieses Bundesgesetzes“.“
  * § 5h Z 2: „Für jene Teile der Ansprüche nach Z 1, die bis 150% der jeweils geltenden monatlichen Höchstbeitragsgrundlage des § 45 ASVG betragen, sowie für die diesen Teilen entsprechenden Teile der Sonderzahlungen ist ein um 5,7 Prozentpunkte erhöhter Beitrag zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 5b, 5c, 5e, 5f, 5g und 5h VfGG ohne Treffer.
Das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Es gibt deshalb in diesem Modul
keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat zu diesen Paragraphen keinen Treffer; die Rechtsprechung des VfGH und des VwGH
wurde **nicht abgefragt**. Aus dem Wortlaut selbst:

**Wortlautfragen:**

* **Beginn des Ruhebezuges (§ 5b Abs 1 Satz 2):** Der Ruhebezug gebührt „von dem auf den Antrag folgenden Monatsersten an, frühestens jedoch nach Ablauf der Zeit“
  des Weiterbezuges. Endet der Weiterbezug mitten im Monat, sagt der Text nicht, ob der Ruhebezug am Tag danach oder erst am nächsten Monatsersten beginnt; das Modell
  führt beide Lesarten (`ruhebezugBeginn`: nächster Monatserster, `ruhebezugBeginnTagNach`: Tag danach) und `beginnEindeutig` zeigt, ob sie auseinandergehen (`beginn_lesarten`).
* **Angebrochene Monate (§ 5b Abs 2 Satz 2 Z 2):** Die Kürzung gilt „für jeden Monat, der zwischen dem Zeitpunkt der Amtsenthebung und dem Ablauf des
  Monats liegt“, in dem das 65. Lebensjahr vollendet wird. Ob der angebrochene Monat der Enthebung zählt, sagt der Text nicht; `monateBis65` rechnet beide Lesarten, und
  `lesarten_monate_bis_65` zeigt den Unterschied.
* **Untergrenze (§ 5b Abs 2 Schlussteil Satz 1):** „40% der Ruhegenussbemessungsgrundlage“: ob die gekürzte oder die ungekürzte Grundlage gemeint ist, sagt der Satz nicht
  (`Untergrenze`); die zwei Lesarten liefern bei Kürzung verschiedene Beträge (`untergrenze_lesarten`). Für die zweite Lesart (von der ungekürzten Grundlage) spricht, dass sie
  überhaupt eine Wirkung hat: Bei der Lesart von der gekürzten Grundlage ist die Untergrenze immer wirkungslos, weil die Staffel nach Satz 1 schon mindestens 40 vH der
  gekürzten Grundlage ergibt (`untergrenze_wirkungslos`); bei der Lesart von der ungekürzten greift sie bei jeder Kürzung und ersetzt den gekürzten Betrag durch
  den Wert der Staffel ohne Kürzung bei acht Jahren. Ein Gesetzgeber, der einen Satz schreibt, wollte ihm wohl eine Wirkung geben; das ist ein Auslegungsargument, kein Beweis.
* **Ruhebezug unter acht Jahren (§ 5b Abs 2 Satz 1):** Der Satz nennt Prozentsätze erst „nach Vollendung von acht Jahren“; für kürzere Amtszeiten bestimmt er nichts
  (`ruhebezugVH` ist dort `none`, nicht „null“); die pensionsrechtlichen Vorschriften, auf die verwiesen wird, stehen außerhalb dieses Gesetzes.
* **Verweis „nach § 5b Abs. 2 letzter Satz“ (§ 5c Abs 1 Satz 4):** Der letzte Satz des § 5b Abs 2 ist heute die Übergangsregel für bis 31. 12. 2003 erworbene Anwartschaften (Schlussteil Satz 3), die keine
  Kürzung enthält. Das Modell liest den Verweis als Kürzung nach Satz 2 Z 2 (die einzige Kürzung des Absatzes); der Verweis stammt vermutlich aus einer früheren Fassung und ist beim Einfügen
  der Schlusssätze nicht angepasst worden (Annahme).
* **Maßgebliches Lebensjahr (§ 5b Abs 2 Schlussteil Satz 2):** Auf das „nach Z 1 und 2 jeweils in Betracht kommende Lebensjahr“ ist § 236c Abs 1 BDG anzuwenden. § 236c ist seit 2. September 2017
  außer Kraft (§ 284 Abs 91 Z 6 BDG, `NOR40277171`), der Verweis geht heute ins Leere; die frühere Fassung wurde nicht gelesen, ob sie das
  Alter von 65 Jahren ändert, ist offen. Das Modell nimmt 65 an (`monateBis65`), das Lebensjahr ist aber ein Parameter (`monateBisLebensjahr`).
* **Zeiten, die „nicht zur Auswirkung gelangen“ (§ 5c Abs 1 Satz 3):** Der Satz rechnet sie der nächst niedrigeren Funktion zu. Welche Zeiten das sind (wegen
  der Höchstgrenze nach Satz 2 oder wegen eines unvollen Jahres), sagt der Text nicht; deshalb ist Satz 3 nicht modelliert.
* **Teilverzicht (§ 5e Satz 2):** Der Beitrag für den „entsprechenden Teil“ der Geldentschädigung bei Verzicht auf nur eine der beiden Anwartschaften ist im
  Text nicht beziffert (`beitragssatzMilli` ist dort `none`).

## Befunde

* **Acht Jahre sind die Schwelle (`ruhebezugVH`):** 95 Monate Amtstätigkeit geben nach § 5b Abs 2 Satz 1 nichts vor, 96 Monate 40 vH, jedes weitere volle Jahr 5 vH
  mehr, jeder restliche Monat 0,417 vH (`ruhebezug_grenzen`); zwölf Monate zu 0,417 vH ergeben 5,004 vH, also etwas mehr als das volle Jahr (`monate_vs_jahr`).
* **Voraussetzungen des Anspruchs (`zuerkennungVoraussetzungen`):** § 5b Abs 1 Satz 1 verlangt einen Antrag und die Beendigung der Amtstätigkeit; ohne beides fehlen die Voraussetzungen der Zuerkennung.
* **Kein Ruhebezug bei Enthebung nach lit b und c (`ruhebezugAusgeschlossen`):** nur diese beiden Endegründe; die Enthebung nach lit a und d kürzt (`kuerzungAnwendbar`).
* **Die Kürzung hängt an den Monaten bis zum 65. Lebensjahr (`rgblProzentGekuerzt`):** je Monat 0,28 Prozentpunkte von 80; ab 286 Monaten wäre die Grundlage 0
  (Abrundung auf null, kein negativer Wert).
* **Die Zulage ist gedeckelt (`zulageCent`):** Höchstens 80 vH des Differenzbetrages der höchsten innegehabten Funktion; bei zehn Jahren in der höchsten Funktion ist die
  Grenze genau erreicht, bei elf wird gekappt (`zulage_grenzen`); bei gekürzter Ruhegenussbemessungsgrundlage wird auch das Höchstausmaß entsprechend gekürzt
  (Satz 4).
* **Zulagen-Ruhebezug (`zulagenRuhebezug`):** Ohne Anspruch auf Ruhebezug nach § 5b, aber mit drei Jahren in einer Funktion nach § 5c Abs 1 auf Antrag; zwei Jahre genügen nicht.
* **Der Verzicht ist endgültig (`widerrufZulaessig`):** Ein Widerruf ist unzulässig (§ 5e Satz 3).
* **Nur zwei Todesfälle sind ausdrücklich genannt (`versorgungsanspruch`):** das Mitglied im Amt und der Empfänger eines Ruhebezuges; für andere Fälle
  sagt § 5f nichts (`offen`).
* **Das neue Pensionsregime beginnt mit dem 1. Jänner 2005 (`regime`):** Wer sein Amt am 31. Dezember 2004 antrat, bleibt im Regime des VfGG, wer am 1. Jänner 2005 antrat,
  fällt unter ASVG und APG (§ 5b Abs 5).
* **Der erhöhte Beitrag trifft nur den Teil bis 150 vH der Höchstbeitragsgrundlage (`beitragMitZuschlag`):** Ein Anspruch genau in Höhe der Grenze zahlt den vollen
  Zuschlag, jeder Cent darüber den Grundsatz; ohne Zuschlag (Satz 0) liefert die Rechnung den Grundbeitrag (`zuschlag_grenzen`).

**Annahmen:**

* Beträge in ganzen Cent, abgerundet; Prozentsätze in Tausendsteln eines vH (`Milli`), der Satz 0,417 vH als 417.
* Die Amtstätigkeit wird in vollen Monaten gemessen; ein Jahr hat zwölf Monate.
* Der Beitrag nach § 13a PG (Grundsatz in § 5h) ist ein Parameter in Hundertsteln eines vH, weil sein Wert in § 13a PG steht, nicht in diesem Gesetz.
* Sonderzahlungen (§ 5e Satz 2, § 5h Z 2) sind nicht gesondert gerechnet: Der Aufrufer gibt den Betrag einschließlich ihrer Anteile.

## Mutationstest

`tools/mutiere.py`: 210 Mutanten, 201 gültig, 199 getötet, 2 überlebt, 9 ungültig. Die beiden Überlebenden verschieben in `monatsIndex` den Monat um eins (`- 0`, `+ 1`); `monatsIndex` wird nur für Differenzen verwendet, bei denen sich eine gleichmäßige Verschiebung aufhebt (gleichwertig). `monate_vs_jahr` hat keinen brechenden Mutanten (reine Zahlenrechnung ohne Bezug zu einer mutierbaren Definition). `Milli` hat keinen gültigen Mutanten (Abkürzung für `Nat`). Die Sätze `monate_ueber_jahre`, `gekuerzt_beispiele`, `zulage_hoechstausmass_funktion` und `beginn_lesarten` sind wegen früherer Überlebender entstanden.

## Nicht modelliert

* @nicht-modelliert p5b/abs2/satz2: Verweisung auf § 5 Abs 2 PG 1965 mit Maßgaben; die Maßgaben stehen in Z 1 und Z 2 (modelliert), der Inhalt des § 5 Abs 2 PG im Pensionsgesetz.
* @nicht-modelliert p5b/abs2/s1/satz2: Verweisung auf § 236c Abs 1 BDG 1979 (maßgebliches Lebensjahr nach Z 1 und 2); § 236c wurde nicht gelesen, das Modell nimmt 65 an und führt das Lebensjahr als Parameter (`monateBisLebensjahr`, siehe Spannungen).
* @nicht-modelliert p5b/abs2/s1/satz3: Übergangsregel für bis 31. 12. 2003 nach altem Recht erworbene Anwartschaften („bleiben unberührt“) ohne Rechenregel; die alte Rechtslage ist nicht Teil des geltenden Textes.
* @nicht-modelliert p5b/abs3/satz1: Verweisung auf Abschnitt XIII PG 1965 (Hinterbliebenen- und Pensionsbemessung) mit Maßgaben; Inhalt im Pensionsgesetz und im APG.
* @nicht-modelliert p5b/abs3/z1: Maßgabe zur Verweisung auf Abschnitt XIII PG 1965 (Dauer der Amtstätigkeit statt ruhegenussfähiger Gesamtdienstzeit); keine eigene Rechenregel, Inhalt im Pensionsgesetz.
* @nicht-modelliert p5b/abs3/z2: Maßgabe zur Verweisung auf das APG (nur die Zeit der Amtstätigkeit zugrunde zu legen); keine eigene Rechenregel, Inhalt im APG.
* @nicht-modelliert p5b/abs4: Verweisung auf § 12 Abs 4 und 5 des Bezügegesetzes für den Beitrag nach § 5e; Inhalt im Bezügegesetz.
* @nicht-modelliert p5c/abs1/satz3: Wortlautfrage: Welche Zeiten „für die höhere Funktion nicht zur Auswirkung gelangen“, sagt der Text nicht (Höchstgrenze oder unvolles Jahr); ohne Lesart keine Rechenregel (siehe Spannungen).
* @nicht-modelliert p5f/t1/satz2: Verweisung auf die für Bundesbeamte und ihre Hinterbliebenen geltenden gleichartigen Bestimmungen; Inhalt außerhalb dieses Gesetzes.
* @nicht-modelliert p5h/z1: Wortersetzung im Gesetzestext des § 13a PG („monatlich wiederkehrende Geldleistungen“ durch „Ruhe(Versorgungs)bezüge“) ohne eigene Rechenregel; bestimmt nur die Bemessungsgrundlage des Beitrags.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5b, 5c, 5e bis 5h VfGG (Ruhebezug, Staffel, Kürzung, Untergrenze in zwei Lesarten, Zulage, Verzicht, Versorgung, Beitrag) | `ruhebezug_grenzen`, `angebrochen_kuerzt_mehr`, `untergrenze_lesarten`, `zuschlag_grenzen`

namespace AustrianLawLean.VfGG.Ruhebezug

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VfGG.Geldentschaedigung (Funktion vh entschaedigung)

/-- Tausendstel eines vH (1 vH = 1000). -/
abbrev Milli := Nat

/-! ## Beginn und Bemessung (§ 5b) -/

/-- **§ 5b Abs 1 Satz 1:** Den Mitgliedern ist auf ihren Antrag nach Beendigung ihrer Amtstätigkeit ein monatlicher Ruhebezug zuzuerkennen: Voraussetzungen sind der
Antrag und die Beendigung der Amtstätigkeit; das Ergebnis `false` besagt nur, dass diese beiden Voraussetzungen nicht beide erfüllt sind.
@key p5b/abs1/satz1 -/
def zuerkennungVoraussetzungen (antragGestellt amtstaetigkeitBeendet : Bool) : Bool := antragGestellt && amtstaetigkeitBeendet

/-- Der erste Tag des Monats nach dem Monat von `d`. -/
def monatsersterNach (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- **§ 5b Abs 1 Satz 2:** Der Ruhebezug gebührt vom auf den Antrag folgenden Monatsersten an, frühestens jedoch nach Ablauf der Zeit des Weiterbezuges der
Geldentschädigung. Das Modell nimmt als Beginn den ersten Monatsersten nach dem Antrag, der nicht in die Zeit des Weiterbezuges fällt (siehe Spannungen).
@key p5b/abs1/satz2 -/
def ruhebezugBeginn (antrag : Datum) (letzterTagWeiterbezug : Option Datum) : Datum :=
  let c := monatsersterNach antrag
  match letzterTagWeiterbezug with
  | none => c
  | some e => if Datum.le c e then monatsersterNach e else c

/-- Zweite Lesart von § 5b Abs 1 Satz 2: Fällt der Monatserste nach dem Antrag in die Zeit des Weiterbezuges, beginnt der Ruhebezug am Tag nach Ablauf dieser Zeit
(nicht erst am nächsten Monatsersten). -/
def ruhebezugBeginnTagNach (antrag : Datum) (letzterTagWeiterbezug : Option Datum) : Datum :=
  let c := monatsersterNach antrag
  match letzterTagWeiterbezug with
  | none => c
  | some e => if Datum.le c e then e.plusTage 1 else c

/-- Ob beide Lesarten zum selben Beginn führen (`ja`) oder auseinandergehen (`offen`). -/
def beginnEindeutig (antrag : Datum) (letzterTagWeiterbezug : Option Datum) : Wertung :=
  if ruhebezugBeginn antrag letzterTagWeiterbezug = ruhebezugBeginnTagNach antrag letzterTagWeiterbezug then .ja else .offen

/-- Die Gründe, aus denen die Amtstätigkeit endet (soweit § 5b sie unterscheidet). -/
inductive Endegrund where
  /-- Enthebung nach § 10 Abs 1 lit a (Umstand nach Art 147 Abs 4 B-VG). -/
  | enthebungLitA
  /-- Enthebung nach § 10 Abs 1 lit b (drei unentschuldigte Versäumnisse). -/
  | enthebungLitB
  /-- Enthebung nach § 10 Abs 1 lit c (unwürdiges Verhalten, gröbliche Verletzung der Geheimhaltung). -/
  | enthebungLitC
  /-- Enthebung nach § 10 Abs 1 lit d (Gebrechen). -/
  | enthebungLitD
  /-- Ein anderer Grund (etwa Altersgrenze). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 5b Abs 2 Satz 1 (erster Halbsatz):** Kein Anspruch auf Ruhebezug besteht, wenn die Amtstätigkeit infolge eines der in § 10 Abs 1 lit b und c genannten
Gründe endet; `false` heißt nur, dass dieser Ausschluss nicht greift.
@key p5b/abs2/satz1 -/
def ruhebezugAusgeschlossen : Endegrund → Bool
  | .enthebungLitB => true
  | .enthebungLitC => true
  | _ => false

/-- **§ 5b Abs 2 Satz 1:** Die Ruhegenussbemessungsgrundlage beträgt 80 vH der Geldentschädigung nach § 4 Abs 1 Z 3 (Milli).
@key p5b/abs2/satz1 -/
def rgblMilli : Milli := 80000

/-- Die Ruhegenussbemessungsgrundlage in Cent bei `milli` Tausendstel vH der Entschädigung der übrigen Mitglieder. -/
def rgblCent (ausgangsbetragCent : Nat) (milli : Milli) : Nat := entschaedigung .uebrigesMitglied ausgangsbetragCent * milli / 100000

/-- **§ 5b Abs 2 Satz 1:** Nach Vollendung von acht Jahren der Amtstätigkeit gebühren 40 vH der Ruhegenussbemessungsgrundlage, für jedes weitere volle Jahr 5 vH
mehr und für jeden restlichen vollen Monat 0,417 vH mehr. Vor acht vollen Jahren bestimmt der Satz nichts (`none`).
@key p5b/abs2/satz1 -/
def ruhebezugVH (monate : Nat) : Option Milli :=
  if monate / 12 < 8 then none else some (40000 + 5000 * (monate / 12 - 8) + 417 * (monate % 12))

/-- Der Ruhebezug in Cent ohne Kürzung (Satz 1) bei `monate` Monaten Amtstätigkeit. -/
def ruhebezug (ausgangsbetragCent monate : Nat) : Option Nat :=
  (ruhebezugVH monate).map fun m => rgblCent ausgangsbetragCent rgblMilli * m / 100000

/-- **§ 5b Abs 2 Satz 2 Z 1:** Die Kürzung gilt für die Amtsenthebung vor dem vollendeten 65. Lebensjahr nach § 10 Abs 1 lit a oder d (anstelle der Versetzung in
den Ruhestand); bei den anderen Endegründen nicht.
@key p5b/abs2/z1 -/
def kuerzungAnwendbar : Endegrund → Bool
  | .enthebungLitA => true
  | .enthebungLitD => true
  | _ => false

/-- Index des Kalendermonats. -/
def monatsIndex (d : Datum) : Nat := d.jahr * 12 + (d.monat - 1)

/-- **§ 5b Abs 2 Satz 2 Z 2:** Die Zahl der Monate zwischen dem Zeitpunkt der Amtsenthebung und dem Ablauf des Monats, in dem das Mitglied das 65. Lebensjahr
vollendet haben wird. Lesart `angebrochenZaehlt = true`: der angebrochene Monat der Enthebung zählt mit; Lesart `false`: nur volle Monate (ein Enthebungsdatum am
Monatsersten zählt den Monat voll). Ab dem 65. Geburtstag keine Kürzung (0).
@key p5b/abs2/z2 -/
def monateBisLebensjahr (lebensjahr : Nat) (angebrochenZaehlt : Bool) (enthebung geburt : Datum) : Nat :=
  let g := geburt.plusJahre lebensjahr
  if Datum.lt enthebung g then
    monatsIndex g - monatsIndex enthebung + (if angebrochenZaehlt || enthebung.tag == 1 then 1 else 0)
  else 0

/-- Der Fall des 65. Lebensjahres (Annahme, siehe Spannungen: § 236c BDG nicht gelesen). -/
def monateBis65 (angebrochenZaehlt : Bool) (enthebung geburt : Datum) : Nat := monateBisLebensjahr 65 angebrochenZaehlt enthebung geburt

/-- **§ 5b Abs 2 Satz 2 Z 2:** Die Ruhegenussbemessungsgrundlage von 80 vH ist je Monat um 0,28 Prozentpunkte zu kürzen (Milli; nicht unter 0).
@key p5b/abs2/z2 -/
def rgblProzentGekuerzt (kuerzMonate : Nat) : Milli := rgblMilli - 280 * kuerzMonate

/-- Die zwei Lesarten der Untergrenze von 40 vH. -/
inductive Untergrenze where
  /-- 40 vH der nach Z 2 gekürzten Ruhegenussbemessungsgrundlage. -/
  | vonGekuerzter
  /-- 40 vH der ungekürzten Ruhegenussbemessungsgrundlage von 80 vH. -/
  | vonUngekuerzter
  deriving DecidableEq, Repr

/-- **§ 5b Abs 2 Schlussteil Satz 1:** Der Ruhebezug darf 40 vH der Ruhegenussbemessungsgrundlage nicht unterschreiten (Betrag in Cent je nach Lesart).
@key p5b/abs2/s1/satz1 -/
def untergrenzeCent (l : Untergrenze) (ausgangsbetragCent kuerzMonate : Nat) : Nat :=
  match l with
  | .vonGekuerzter => rgblCent ausgangsbetragCent (rgblProzentGekuerzt kuerzMonate) * 40000 / 100000
  | .vonUngekuerzter => rgblCent ausgangsbetragCent rgblMilli * 40000 / 100000

/-- Der Ruhebezug bei Kürzung um `kuerzMonate` Monate: die Staffel nach `ruhebezugVH` von der gekürzten Grundlage, nicht unter der Untergrenze.
@key p5b/abs2/s1/satz1 -/
def ruhebezugGekuerzt (l : Untergrenze) (ausgangsbetragCent monate kuerzMonate : Nat) : Option Nat :=
  (ruhebezugVH monate).map fun m =>
    max (rgblCent ausgangsbetragCent (rgblProzentGekuerzt kuerzMonate) * m / 100000) (untergrenzeCent l ausgangsbetragCent kuerzMonate)

/-- Das Pensionsregime. -/
inductive Regime where
  /-- Die pensionsrechtlichen Vorschriften dieses Bundesgesetzes. -/
  | verfassungsgerichtshofgesetz
  /-- ASVG und APG. -/
  | asvgApg
  deriving DecidableEq, Repr

/-- **§ 5b Abs 5:** Für Mitglieder, deren Amtstätigkeit nach dem 31. Dezember 2004 beginnt, gelten ASVG und APG statt der pensionsrechtlichen Vorschriften dieses
Bundesgesetzes.
@key p5b/abs5/satz1
@key p5b/abs5/satz2 -/
def regime (amtsbeginn : Datum) : Regime :=
  if Datum.le amtsbeginn ⟨2004, 12, 31⟩ then .verfassungsgerichtshofgesetz else .asvgApg

/-! ## Zulagen (§ 5c) -/

/-- Der Differenzbetrag zwischen der Geldentschädigung der Funktion und der der übrigen Mitglieder (Cent). -/
def differenzCent (f : Funktion) (ausgangsbetragCent : Nat) : Nat :=
  entschaedigung f ausgangsbetragCent - entschaedigung .uebrigesMitglied ausgangsbetragCent

/-- **§ 5c Abs 1 Satz 1 und 2:** Die Zulage beträgt für jedes volle Jahr in der Funktion des Präsidenten (`jahrePraes`) oder in der des Vizepräsidenten und
der ständigen Referenten (`jahreVizeRef`) 8 vH des jeweiligen Differenzbetrages, höchstens 80 vH des Differenzbetrages der höchsten innegehabten Funktion. Das
Höchstausmaß ist bei gekürzter Ruhegenussbemessungsgrundlage (`rgblProzent`, Satz 4) im Verhältnis zu 80 vH gekürzt.
@key p5c/abs1/satz1
@key p5c/abs1/satz2
@key p5c/abs1/satz4 -/
def zulageCent (ausgangsbetragCent jahrePraes jahreVizeRef : Nat) (rgblProzent : Milli) : Nat :=
  let dp := differenzCent .praesident ausgangsbetragCent
  let dv := differenzCent .vizepraesident ausgangsbetragCent
  let summe := dp * 8 * jahrePraes / 100 + dv * 8 * jahreVizeRef / 100
  let hoechste := if 0 < jahrePraes then dp else dv
  min summe (hoechste * 80 / 100 * rgblProzent / rgblMilli)

/-- **§ 5c Abs 2:** Hat das Mitglied noch keinen Anspruch auf Ruhebezug nach § 5b erworben, aber zumindest drei Jahre Funktionen nach Abs 1 innegehabt, ist ihm
auf Antrag ein monatlicher Ruhebezug in Höhe der Zulage zuzuerkennen.
@key p5c/abs2 -/
def zulagenRuhebezug (antrag hatAnspruchNach5b : Bool) (funktionsjahre : Nat) : Bool :=
  antrag && !hatAnspruchNach5b && 3 ≤ funktionsjahre

/-! ## Pensionsbeitrag und Verzicht (§ 5e) -/

/-- Der Verzicht auf Anwartschaften (§ 5e Satz 1). -/
inductive Verzicht where
  /-- Kein Verzicht. -/
  | keiner
  /-- Verzicht nur auf den Ruhebezug nach § 5b. -/
  | nurRuhebezug
  /-- Verzicht nur auf die Zulage nach § 5c. -/
  | nurZulage
  /-- Verzicht auf beide Anwartschaften. -/
  | beide
  deriving DecidableEq, Repr

/-- **§ 5e Satz 1 und 2:** Ohne Verzicht beträgt der Beitrag 22,79 vH der Geldentschädigung und der Sonderzahlungen; bei Verzicht auf beide nichts; bei Teilverzicht
den „entsprechenden Teil“, den der Text nicht beziffert (`none`).
@key p5e/t1/satz1
@key p5e/t1/satz2 -/
def beitragssatzMilli : Verzicht → Option Milli
  | .keiner => some 22790
  | .beide => some 0
  | .nurRuhebezug => none
  | .nurZulage => none

/-- Der Beitrag in Cent von der Geldentschädigung einschließlich Sonderzahlungen. -/
def beitragCent (v : Verzicht) (entschaedigungCent : Nat) : Option Nat :=
  (beitragssatzMilli v).map fun s => entschaedigungCent * s / 100000

/-- **§ 5e Satz 3:** Ein Widerruf des Verzichts ist unzulässig.
@key p5e/t1/satz3 -/
def widerrufZulaessig : Bool := false

/-! ## Hinterbliebene und Anwendungsbereich (§§ 5f, 5g) -/

/-- Die Todesfälle des § 5f Satz 1. -/
inductive Todesfall where
  /-- Ein Mitglied stirbt während der Amtstätigkeit. -/
  | mitgliedImAmt
  /-- Der Empfänger eines Ruhebezuges nach § 5b stirbt. -/
  | empfaengerRuhebezug
  /-- Ein anderer Fall (etwa ein ausgeschiedenes Mitglied ohne Ruhebezug). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 5f Satz 1:** Stirbt ein Mitglied während der Amtstätigkeit oder der Empfänger eines Ruhebezuges, erhalten die Hinterbliebenen eine Versorgung; für andere Fälle
sagt der Satz nichts (`offen`).
@key p5f/t1/satz1 -/
def versorgungsanspruch : Todesfall → Wertung
  | .mitgliedImAmt => .ja
  | .empfaengerRuhebezug => .ja
  | .sonstiger => .offen

/-- **§ 5f Satz 3:** Der Bemessung der Versorgungsleistungen sind der Ruhebezug nach § 5b und die Zulage nach § 5c zugrunde zu legen (Summe).
@key p5f/t1/satz3 -/
def versorgungGrundlage (ruhebezugCent zulageCent : Nat) : Nat := ruhebezugCent + zulageCent

/-- **§ 5f Satz 4:** Den Hinterbliebenen kann ein Sterbekostenbeitrag gewährt werden (Möglichkeit, kein Anspruch): in den beiden Todesfällen des Satzes 1; sonst offen.
@key p5f/t1/satz4 -/
def sterbekostenbeitragMoeglich : Todesfall → Wertung
  | .mitgliedImAmt => .ja
  | .empfaengerRuhebezug => .ja
  | .sonstiger => .offen

/-- Die Personenkreise des § 5g. -/
inductive Kreis where
  /-- Ein aktives Mitglied. -/
  | aktivesMitglied
  /-- Ein ehemaliges Mitglied. -/
  | ehemaligesMitglied
  /-- Hinterbliebene eines ehemaligen Mitgliedes. -/
  | hinterbliebeneEhemaliger
  deriving DecidableEq, Repr

/-- **§ 5g:** Die §§ 5b bis 5f sind auch auf ehemalige Mitglieder und auf deren Hinterbliebene anzuwenden.
@key p5g/t1 -/
def vorschriftenAnwendbar : Kreis → Bool
  | .aktivesMitglied => true
  | .ehemaligesMitglied => true
  | .hinterbliebeneEhemaliger => true

/-! ## Erhöhter Beitrag (§ 5h) -/

/-- **§ 5h Z 2:** Für den Teil der Ansprüche bis 150 vH der monatlichen Höchstbeitragsgrundlage nach § 45 ASVG ist ein um 5,7 Prozentpunkte erhöhter Beitrag zu
entrichten; für den übrigen Teil gilt der Grundsatz des § 13a PG (`grundsatzHundertstel`, Hundertstel eines vH, weil sein Wert in § 13a PG steht).
@key p5h/t1/satz1
@key p5h/z2 -/
def beitragMitZuschlag (grundsatzHundertstel anspruchCent hoechstbeitragsgrundlageCent : Nat) : Nat :=
  let grenze := hoechstbeitragsgrundlageCent * 150 / 100
  let unten := min anspruchCent grenze
  let oben := anspruchCent - unten
  unten * (grundsatzHundertstel + 570) / 10000 + oben * grundsatzHundertstel / 10000

/-! ## Sätze und Beispiele -/

/-- Beginn: Antrag am 15. 3. 2027 (Monatserster 1. 4. 2027); bei Weiterbezug bis 30. 6. 2027 beginnt der Ruhebezug am 1. 7. 2027, bei Weiterbezug bis 31. 3.
am 1. 4. (Antrag im Dezember: der 1. Jänner des Folgejahres). -/
theorem beginn_beispiele :
    ruhebezugBeginn ⟨2027, 3, 15⟩ none = ⟨2027, 4, 1⟩ ∧ ruhebezugBeginn ⟨2027, 3, 15⟩ (some ⟨2027, 6, 30⟩) = ⟨2027, 7, 1⟩ ∧
    ruhebezugBeginn ⟨2027, 3, 15⟩ (some ⟨2027, 3, 31⟩) = ⟨2027, 4, 1⟩ ∧ ruhebezugBeginn ⟨2027, 3, 15⟩ (some ⟨2027, 4, 1⟩) = ⟨2027, 5, 1⟩ ∧
    ruhebezugBeginn ⟨2027, 3, 15⟩ (some ⟨2027, 2, 28⟩) = ⟨2027, 4, 1⟩ ∧ ruhebezugBeginn ⟨2026, 12, 20⟩ none = ⟨2027, 1, 1⟩ ∧
    ruhebezugBeginn ⟨2027, 3, 1⟩ none = ⟨2027, 4, 1⟩ := by decide

/-- Der Ausschluss gilt bei lit b und c; bei den übrigen Endegründen nennt § 5b keinen Ausschluss (das Ergebnis `false` heißt nur: kein Ausschlussgrund aus dieser Vorschrift). -/
theorem ausschluss_beispiele :
    ruhebezugAusgeschlossen .enthebungLitB = true ∧ ruhebezugAusgeschlossen .enthebungLitC = true ∧
    ruhebezugAusgeschlossen .enthebungLitA = false ∧ ruhebezugAusgeschlossen .enthebungLitD = false ∧
    ruhebezugAusgeschlossen .sonstiger = false ∧ kuerzungAnwendbar .enthebungLitA = true ∧ kuerzungAnwendbar .enthebungLitD = true ∧
    kuerzungAnwendbar .enthebungLitB = false ∧ kuerzungAnwendbar .enthebungLitC = false ∧ kuerzungAnwendbar .sonstiger = false := by decide

/-- Staffel: 95 Monate nichts, 96 Monate 40 vH, 107 Monate 40 vH plus elf Monate zu 0,417 vH, 108 Monate 45 vH, 120 Monate 50 vH. -/
theorem ruhebezug_grenzen :
    ruhebezugVH 0 = none ∧ ruhebezugVH 95 = none ∧ ruhebezugVH 96 = some 40000 ∧ ruhebezugVH 97 = some 40417 ∧
    ruhebezugVH 107 = some 44587 ∧ ruhebezugVH 108 = some 45000 ∧ ruhebezugVH 120 = some 50000 := by decide

/-- Beträge bei einem Rechenbeispiel von 1 000 000 Cent Ausgangsbetrag: Grundlage 720 000 Cent; 96 Monate 288 000, 108 Monate 324 000; unter acht Jahren nichts. -/
theorem ruhebezug_betraege :
    rgblCent 1000000 rgblMilli = 720000 ∧ ruhebezug 1000000 96 = some 288000 ∧ ruhebezug 1000000 108 = some 324000 ∧
    ruhebezug 1000000 107 = some 321026 ∧ ruhebezug 1000000 95 = none := by decide

/-- Zwölf Monate zu 0,417 vH sind etwas mehr als ein volles Jahr zu 5 vH. -/
theorem monate_vs_jahr : 417 * 12 = 5004 ∧ 5000 < 417 * 12 := by decide

/-- Mehr Amtszeit, mehr Ruhebezug (ab acht Jahren): jeder Monat mehr bringt nicht weniger, bei Jahresübergang bleibt der Staffelsprung 5000 gegen 417·11. -/
theorem ruhebezug_nicht_fallend :
    (List.range 12).all (fun m => (ruhebezugVH (96 + m)).getD 0 ≤ (ruhebezugVH (97 + m)).getD 0) = true := by decide

/-- Die Lesarten der angebrochenen Monate: Enthebung am 15. 1. 2020 bei 65. Geburtstag am 10. 3. 2020 (Geburt 10. 3. 1955): 2 Monate nur volle, 3 mit angebrochenem; am
1. 1. 2020 beide 3; ab dem 65. Geburtstag keine Kürzung; im selben Monat vor dem Geburtstag am 5.: 0 nur volle, 1 mit angebrochenem. -/
theorem lesarten_monate_bis_65 :
    monateBis65 false ⟨2020, 1, 15⟩ ⟨1955, 3, 10⟩ = 2 ∧ monateBis65 true ⟨2020, 1, 15⟩ ⟨1955, 3, 10⟩ = 3 ∧
    monateBis65 false ⟨2020, 1, 1⟩ ⟨1955, 3, 10⟩ = 3 ∧ monateBis65 true ⟨2020, 1, 1⟩ ⟨1955, 3, 10⟩ = 3 ∧
    monateBis65 false ⟨2020, 3, 10⟩ ⟨1955, 3, 10⟩ = 0 ∧ monateBis65 true ⟨2020, 3, 9⟩ ⟨1955, 3, 10⟩ = 1 ∧
    monateBis65 false ⟨2020, 3, 5⟩ ⟨1955, 3, 10⟩ = 0 ∧ monateBis65 true ⟨2020, 3, 5⟩ ⟨1955, 3, 10⟩ = 1 := by decide +kernel

/-- Die Lesart mit angebrochenem Monat kürzt nie weniger als die mit vollen Monaten. -/
theorem angebrochen_kuerzt_mehr (e g : Datum) : monateBis65 false e g ≤ monateBis65 true e g := by
  unfold monateBis65 monateBisLebensjahr
  by_cases h : Datum.lt e (g.plusJahre 65) = true
  · simp only [h, ite_true, Bool.false_or, Bool.true_or]
    split <;> omega
  · simp [h]

/-- Kürzung: 0 Monate 80 vH, 100 Monate 52 vH, 285 Monate 0,2 vH, 286 Monate und mehr 0 (kein negativer Wert). -/
theorem kuerzung_beispiele :
    rgblProzentGekuerzt 0 = 80000 ∧ rgblProzentGekuerzt 1 = 79720 ∧ rgblProzentGekuerzt 100 = 52000 ∧ rgblProzentGekuerzt 285 = 200 ∧
    rgblProzentGekuerzt 286 = 0 ∧ rgblProzentGekuerzt 1000 = 0 := by decide

/-- Die Lesarten der Untergrenze liefern bei Kürzung verschiedene Beträge: Beispiel 100 Monate Kürzung, 96 Monate Amtszeit: von der gekürzten Grundlage
187 200 Cent (die Staffel selbst), von der ungekürzten 288 000 Cent. Ohne Kürzung stimmen beide überein. -/
theorem untergrenze_lesarten :
    ruhebezugGekuerzt .vonGekuerzter 1000000 96 100 = some 187200 ∧ ruhebezugGekuerzt .vonUngekuerzter 1000000 96 100 = some 288000 ∧
    ruhebezugGekuerzt .vonGekuerzter 1000000 96 0 = ruhebezugGekuerzt .vonUngekuerzter 1000000 96 0 ∧
    ruhebezugGekuerzt .vonGekuerzter 1000000 96 0 = ruhebezug 1000000 96 ∧ ruhebezugGekuerzt .vonGekuerzter 1000000 95 100 = none := by decide

/-- Die Untergrenze von der ungekürzten Grundlage ist nie niedriger als die von der gekürzten. -/
theorem untergrenze_ungekuerzt_hoeher (a k : Nat) : untergrenzeCent .vonGekuerzter a k ≤ untergrenzeCent .vonUngekuerzter a k := by
  unfold untergrenzeCent rgblCent rgblProzentGekuerzt
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  exact Nat.sub_le _ _

/-- Pensionsregime: 31. 12. 2004 alt, 1. 1. 2005 neu. -/
theorem regime_grenzen :
    regime ⟨2004, 12, 31⟩ = .verfassungsgerichtshofgesetz ∧ regime ⟨2005, 1, 1⟩ = .asvgApg ∧ regime ⟨1990, 1, 1⟩ = .verfassungsgerichtshofgesetz ∧
    regime ⟨2020, 6, 1⟩ = .asvgApg := by decide

/-- Differenzbeträge (Beispiel 1 000 000 Cent): Präsident 900 000, Vizepräsident und Referent 700 000, übrige Mitglieder 0. -/
theorem differenz_beispiele :
    differenzCent .praesident 1000000 = 900000 ∧ differenzCent .vizepraesident 1000000 = 700000 ∧
    differenzCent .staendigerReferent 1000000 = 700000 ∧ differenzCent .uebrigesMitglied 1000000 = 0 := by decide

/-- Zulage: Zehn Jahre als Präsident 720 000 (genau die Grenze von 80 vH), elf Jahre bleiben bei 720 000, neun Jahre 648 000; vier Jahre Präsident und sechs Jahre Vizepräsident
624 000 (unter der Grenze 720 000); gekürzte Grundlage (52 vH statt 80) kürzt auch die Grenze: 468 000. -/
theorem zulage_grenzen :
    zulageCent 1000000 10 0 80000 = 720000 ∧ zulageCent 1000000 11 0 80000 = 720000 ∧ zulageCent 1000000 9 0 80000 = 648000 ∧
    zulageCent 1000000 4 6 80000 = 624000 ∧ zulageCent 1000000 10 0 52000 = 468000 ∧ zulageCent 1000000 0 10 80000 = 560000 ∧
    zulageCent 1000000 0 12 80000 = 560000 ∧ zulageCent 1000000 0 0 80000 = 0 := by decide

/-- Zulagen-Ruhebezug: drei Jahre genügen, zwei nicht; mit Anspruch nach § 5b oder ohne Antrag nicht. -/
theorem zulagenRuhebezug_beispiele :
    zulagenRuhebezug true false 3 = true ∧ zulagenRuhebezug true false 2 = false ∧ zulagenRuhebezug true true 3 = false ∧
    zulagenRuhebezug false false 3 = false ∧ zulagenRuhebezug true false 10 = true := by decide

/-- Beitragssatz: alle Verzichtsfälle; der Beitrag bei 1 000 000 Cent ohne Verzicht 227 900, bei Verzicht auf beide 0, bei Teilverzicht nicht beziffert. -/
theorem beitrag_beispiele :
    beitragssatzMilli .keiner = some 22790 ∧ beitragssatzMilli .beide = some 0 ∧ beitragssatzMilli .nurRuhebezug = none ∧
    beitragssatzMilli .nurZulage = none ∧ beitragCent .keiner 1000000 = some 227900 ∧ beitragCent .beide 1000000 = some 0 ∧
    beitragCent .nurZulage 1000000 = none := by decide

/-- Der Verzicht ist nicht widerruflich. -/
theorem widerruf_unzulaessig : widerrufZulaessig = false := rfl

/-- Versorgung: Die beiden genannten Todesfälle haben Anspruch, der sonstige bleibt offen; ebenso der Sterbekostenbeitrag; die Grundlage ist die Summe. -/
theorem versorgung_beispiele :
    versorgungsanspruch .mitgliedImAmt = .ja ∧ versorgungsanspruch .empfaengerRuhebezug = .ja ∧ versorgungsanspruch .sonstiger = .offen ∧
    sterbekostenbeitragMoeglich .mitgliedImAmt = .ja ∧ sterbekostenbeitragMoeglich .empfaengerRuhebezug = .ja ∧
    sterbekostenbeitragMoeglich .sonstiger = .offen ∧ versorgungGrundlage 288000 720000 = 1008000 ∧ versorgungGrundlage 0 5 = 5 ∧
    versorgungGrundlage 5 0 = 5 := by decide

/-- Alle Kreise: Die Vorschriften gelten auch für ehemalige Mitglieder und Hinterbliebene. -/
theorem kreise_beispiele :
    vorschriftenAnwendbar .aktivesMitglied = true ∧ vorschriftenAnwendbar .ehemaligesMitglied = true ∧
    vorschriftenAnwendbar .hinterbliebeneEhemaliger = true := by decide

/-- Erhöhter Beitrag: Grundsatz 10,25 vH (1025 Hundertstel; nur ein Beispielwert), Höchstbeitragsgrundlage 600 000 Cent, Grenze 900 000 Cent. Ein Anspruch in Höhe der
Grenze zahlt ganz 15,95 vH (143 550 Cent); ein Anspruch von 1 000 000 Cent zahlt für die ersten 900 000 Cent 15,95 vH und für die übrigen 100 000 Cent 10,25 vH
(143 550 plus 10 250). Ohne Grundsatz (Satz 0) bleibt der Zuschlag allein; ohne Anspruch ist der Beitrag 0. -/
theorem zuschlag_grenzen :
    beitragMitZuschlag 1025 900000 600000 = 143550 ∧ beitragMitZuschlag 1025 1000000 600000 = 153800 ∧
    beitragMitZuschlag 1025 0 600000 = 0 ∧ beitragMitZuschlag 0 900000 600000 = 51300 ∧
    beitragMitZuschlag 1025 450000 600000 = 71775 := by decide

/-- Über Jahresgrenzen: Enthebung am 20. 5. 2018 bei Geburt am 10. 3. 1955 (65. Geburtstag 10. 3. 2020): volle Monate 22, mit dem angebrochenen Monat 23; am Monatsersten
(1. 5. 2018) zählt der Monat voll (23); Enthebung am 15. 12. 2019 bei Geburt am 10. 2. 1955: 3 Monate mit angebrochenem. -/
theorem monate_ueber_jahre :
    monateBis65 false ⟨2018, 5, 20⟩ ⟨1955, 3, 10⟩ = 22 ∧ monateBis65 true ⟨2018, 5, 20⟩ ⟨1955, 3, 10⟩ = 23 ∧
    monateBis65 false ⟨2018, 5, 1⟩ ⟨1955, 3, 10⟩ = 23 ∧ monateBis65 true ⟨2019, 12, 15⟩ ⟨1955, 2, 10⟩ = 3 := by decide +kernel

/-- Beginn in beiden Lesarten: Antrag am 15. 3. 2027; endet der Weiterbezug am Monatsende (30. 6.), gehen die Lesarten nicht auseinander (1. 7.), endet er mitten im Monat
(15. 6.), beginnt der Ruhebezug nach der ersten Lesart am 1. 7., nach der zweiten am 16. 6.; ohne Weiterbezug und bei früherem Ende ist der Monatserste maßgeblich. -/
theorem beginn_lesarten :
    ruhebezugBeginn ⟨2027, 3, 15⟩ (some ⟨2027, 6, 30⟩) = ⟨2027, 7, 1⟩ ∧ ruhebezugBeginnTagNach ⟨2027, 3, 15⟩ (some ⟨2027, 6, 30⟩) = ⟨2027, 7, 1⟩ ∧
    beginnEindeutig ⟨2027, 3, 15⟩ (some ⟨2027, 6, 30⟩) = .ja ∧
    ruhebezugBeginn ⟨2027, 3, 15⟩ (some ⟨2027, 6, 15⟩) = ⟨2027, 7, 1⟩ ∧ ruhebezugBeginnTagNach ⟨2027, 3, 15⟩ (some ⟨2027, 6, 15⟩) = ⟨2027, 6, 16⟩ ∧
    beginnEindeutig ⟨2027, 3, 15⟩ (some ⟨2027, 6, 15⟩) = .offen ∧ beginnEindeutig ⟨2027, 3, 15⟩ none = .ja ∧
    beginnEindeutig ⟨2027, 3, 15⟩ (some ⟨2027, 2, 28⟩) = .ja ∧
    ruhebezugBeginn ⟨2027, 3, 15⟩ (some ⟨2027, 4, 1⟩) = ⟨2027, 5, 1⟩ ∧ ruhebezugBeginnTagNach ⟨2027, 3, 15⟩ (some ⟨2027, 4, 1⟩) = ⟨2027, 4, 2⟩ := by decide +kernel

/-- Anspruchsvoraussetzungen: nur mit Antrag und beendeter Amtstätigkeit. -/
theorem zuerkennung_beispiele :
    zuerkennungVoraussetzungen true true = true ∧ zuerkennungVoraussetzungen true false = false ∧ zuerkennungVoraussetzungen false true = false ∧
    zuerkennungVoraussetzungen false false = false := by decide

/-- Das maßgebliche Lebensjahr ist ein Parameter: Mit 63 statt 65 Jahren sind es für dieselbe Enthebung 24 Monate weniger. -/
theorem lebensjahr_parameter :
    monateBisLebensjahr 63 true ⟨2018, 5, 20⟩ ⟨1955, 3, 10⟩ = 0 ∧ monateBisLebensjahr 65 true ⟨2018, 5, 20⟩ ⟨1955, 3, 10⟩ = 23 ∧
    monateBisLebensjahr 64 true ⟨2018, 5, 20⟩ ⟨1955, 3, 10⟩ = 11 ∧ monateBis65 true ⟨2018, 5, 20⟩ ⟨1955, 3, 10⟩ = 23 := by decide +kernel

/-- Die Untergrenze von der gekürzten Grundlage ist nie wirksam: Die Staffel (mindestens 40 000 Tausendstel vH) liefert immer mindestens so viel. -/
theorem untergrenze_wirkungslos (a m k : Nat) (h : ruhebezugVH m ≠ none) :
    ruhebezugGekuerzt .vonGekuerzter a m k = (ruhebezugVH m).map fun v => rgblCent a (rgblProzentGekuerzt k) * v / 100000 := by
  unfold ruhebezugGekuerzt
  cases hv : ruhebezugVH m with
  | none => exact absurd hv h
  | some v =>
    simp only [Option.map_some]
    congr 1
    have hv40 : 40000 ≤ v := by
      unfold ruhebezugVH at hv
      by_cases hm : m / 12 < 8
      · simp [hm] at hv
      · simp only [hm, ite_false, Option.some.injEq] at hv
        have h2 : (40000 : Nat) ≤ 40000 + 5000 * (m / 12 - 8) + 417 * (m % 12) := by omega
        rw [hv] at h2
        exact h2
    unfold untergrenzeCent
    apply Nat.max_eq_left
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ hv40)

/-- Gekürzter Ruhebezug bei Ausgangsbetrag 1 000 000 Cent und 20 Kürzungsmonaten: 120 Monate 334 800 Cent (ungekürzt 360 000), 100 Monate 279 008 Cent, 96 Monate
267 840 Cent (die Staffel wirkt auf die gekürzte Grundlage); unter 96 Monaten nichts. -/
theorem gekuerzt_beispiele :
    ruhebezugGekuerzt .vonGekuerzter 1000000 120 20 = some 334800 ∧ ruhebezugGekuerzt .vonGekuerzter 1000000 100 20 = some 279008 ∧
    ruhebezugGekuerzt .vonGekuerzter 1000000 96 20 = some 267840 ∧ ruhebezugGekuerzt .vonGekuerzter 1000000 95 20 = none ∧
    ruhebezug 1000000 120 = some 360000 := by decide

/-- Das Höchstausmaß der Zulage richtet sich nach der höchsten innegehabten Funktion: schon ein Jahr als Präsident bindet es an den Differenzbetrag des Präsidenten
(720 000), ohne Jahre als Präsident an den des Vizepräsidenten (560 000). -/
theorem zulage_hoechstausmass_funktion :
    zulageCent 1000000 1 20 80000 = 720000 ∧ zulageCent 1000000 0 20 80000 = 560000 := by decide

end AustrianLawLean.VfGG.Ruhebezug
