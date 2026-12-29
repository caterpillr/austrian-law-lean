import AustrianLawLean.Grundlagen.Kuendigungstermin
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeLVBG.Kuendigung

/-!
# NÖ Landes-Vertragsbedienstetengesetz: Kündigungsgründe, Entlassung, Fristende und weitere Endigungsgründe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, Abruf vom 27. Dezember 2026.
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 60 Abs 1 lit f** (`LNO40084240`): „mit dem Ablauf des Kalenderjahres, in dem er das 65. Lebensjahr vollendet hat, sofern er einen Anspruch
  auf Leistungen aus der gesetzlichen Pensionsversicherung hat; mangels eines solchen Anspruches mit dem Ablauf des Monates, in dem der
  Anspruch auf diese Leistung entsteht, spätestens aber mit dem Ablauf des Kalenderjahres, in dem er das 68. Lebensjahr vollendet hat“
* **§ 60 Abs 4** (`LNO40084240`), Satz 2: „Eine entgegen den Vorschriften des § 63 ausgesprochene Entlassung gilt als Kündigung, wenn der
  angeführte Entlassungsgrund einen Kündigungsgrund im Sinne des § 61 Abs. 2 darstellt; liegt auch kein Kündigungsgrund vor, so ist die
  ausgesprochene Entlassung rechtsunwirksam.“
* **§ 60 Abs 5** (`LNO40084240`): „Die Vertragsbediensteten haben das Recht, eine gemäß Abs. 4 rechtsunwirksame Kündigung oder Entlassung
  gegen Entschädigung im Sinne des § 25 Abs. 3 zweiter und dritter Satz als wirksam anzuerkennen.“
* **§ 61 Abs 2 lit f** (`LNO40078206`): „wenn der (unkündbare) Vertragsbedienstete vor dem Zeitpunkt der Beendigung des Dienstverhältnisses
  das für Leistungen aus dem Versicherungsfall des Alters in der gesetzlichen Pensionsversicherung vorgeschriebene Anfallsalter erreicht hat“
* **§ 61 Abs 2 lit h** (`LNO40078206`): „es sei denn, daß das Dienstverhältnis des Vertragsbediensteten durch die Kündigung in einem Zeitpunkt
  enden würde, in dem er das 50. Lebensjahr vollendet und bereits zehn Jahre in diesem Dienstverhältnis zugebracht hat“
* **§ 61 Abs 2 lit i** (`LNO40078206`): „wenn der Vertragsbedienstete trotz Ermahnung gegen das Verhüllungsverbot im Sinne von § 2
  Anti-Gesichtsverhüllungsgesetz (AGesVG), BGBl. I Nr. 68/2017, verstößt.“
* **§ 61 Abs 3** (`LNO40078206`): „Eine Kündigung nach Abs. 1 kann nur binnen eines Monats nach Zugang der Kündigung bei Gericht angefochten
  werden.“
* **§ 62 Abs 1** (`LNO40006166`), Satz 2: „Sie hat, wenn sie nach Wochen bemessen ist, mit dem Ablauf einer Woche, wenn sie nach Monaten
  bemessen ist, mit dem Ablauf eines Kalendermonates zu enden.“
* **§ 62 Abs 2** (`LNO40006166`): „ein Sonderurlaub im Ausmaß von wöchentlich mindestens einem Fünftel der vertraglich vereinbarten
  Wochenarbeitszeit zu gewähren.“
* **§ 63 Abs 2 lit e** (`LNO40058432`): „wenn der Vertragsbedienstete eine unzulässige Nebenbeschäftigung gemäß § 18 ausübt und er diese
  Beschäftigung trotz Weisung gemäß § 18 in Verbindung mit § 39 Abs. 6 NÖ LBG nicht aufgibt“
* **§ 63 Abs 3** (`LNO40058432`): „Das Dienstverhältnis endet auch dann, wenn die Rechtsfolge der Verurteilung bedingt nachgesehen wurde.“
* **§ 63 Abs 4** (`LNO40058432`): „Das Dienstverhältnis gilt mit dem Tag des Verlustes der Staatsbürgerschaft/Staatsangehörigkeit als aufgelöst“
* **§ 63 Abs 6** (`LNO40058432`): „Eine Entlassung nach Abs. 2 kann nur binnen eines Monats nach Zugang der Entlassung bei Gericht angefochten
  werden.“

## Rechtsprechung

Am 27. 12. 2026 im RIS (Justiz, Rechtssätze) nach ‚Landes-Vertragsbedienstetengesetz UND Entlassung‘ und ‚… UND Kündigung‘ gesucht: kein
Treffer. RS0029273 (Unverzüglichkeit der Kündigung von Vertragsbediensteten) ist im oberösterreichischen Modul zitiert und hier nicht
gerechnet.

Am 28. 12. 2026 in den Entscheidungstexten (Justiz) nach ‚NÖ LVBG‘ gesucht: **OGH 23. 9. 2025, 9 ObA 28/25w**
(ECLI:AT:OGH0002:2025:009OBA00028.25W.0923.000) zu § 60 Abs 5 und § 63 Abs 6 (siehe Spannungen und Befunde).

## Spannungen

### Keine Entschädigung ohne Anfechtung, außer nach fristgerechter Anerkennung
**Art:** Einschränkung

**Wortlaut:** § 63 Abs 6 Satz 2: „Eine innerhalb dieser Frist nicht angefochtene Entlassung ist rechtswirksam und führt zum Ausschluss einer Entschädigung nach § 25 Abs. 3.“ (`LNO40058432`)

**Rechtsprechung:** OGH 23. 9. 2025, 9 ObA 28/25w (ECLI:AT:OGH0002:2025:009OBA00028.25W.0923.000): »§ 63 Abs 6 Satz 2 zweiter Teil NÖ LVBG ist jedenfalls dann unanwendbar, wenn der Landesvertragsbedienstete – wie hier die Klägerin – bereits vor Ablauf der Frist des § 63 Abs 6 Satz 1 NÖ LVBG die Anerkennung der Beendigung gegen Entschädigung gewählt hat.«

**Modell:** `entschaedigungAusgeschlossen` folgt der Entscheidung; bei späterer Anerkennung und bei einer Kündigung `offen`.

## Geltungsbeginn

§ 60 gilt in dieser Fassung seit 6. 1. 2026, in Abs 1 und 4 gleichlautend seit 16. 6. 2025; § 61 seit 17. 6. 2025 (lit i neu),
§ 62 seit 1. 1. 2015, § 63 seit 17. 8. 2021 (Vergleich im Kopf von `NOeLVBG.Kuendigung`). Die Funktionen mit `stichtag` geben vor
16. 6. 2025 (Altersende, Anfechtung) beziehungsweise 17. 8. 2021 (Entlassungsfolge) `none`.

## Lesarten

* „Lebensjahr vollendet“ in lit f: Das Kalenderjahr ist das des 65. (68.) Geburtstags. Wer am 1. Jänner geboren ist, vollendet das Lebensjahr
  nach § 903 ABGB mit Beginn des Geburtstags; ob dann das Vorjahr gemeint ist, bleibt offen.
* § 61 Abs 2 lit f und g nennen den ‚(unkündbaren)‘ Vertragsbediensteten in Klammern. Ob sie nur für Unkündbare gelten oder auch für
  sie, sagt der Text nicht: Bei Unkündbaren trägt der Grund, bei anderen ist er `offen`.
* Zum 50. Lebensjahr am Ende eines Tages: am Vortag des Geburtstags `offen` (wie im oberösterreichischen Modul).

## Befunde

* **Die NÖ-Liste hat keinen Nichteignungsgrund**, wie ihn § 53 Abs 2 Z 2 Oö. LVBG nennt; weil die Aufzählung nicht erschöpfend ist, folgt
  daraus kein „nein“.
* **Eine nicht angefochtene Kündigung oder Entlassung wird wirksam**, auch wenn sie rechtsunwirksam war (§ 61 Abs 3, § 63 Abs 6;
  am Beispiel eines Zugangs am 7. Februar 2027: `noeEnde_nach_frist_wirksam`).
* **Die Entschädigung geht dabei nicht in jedem Fall verloren.** Wer die unberechtigte Entlassung innerhalb der Monatsfrist gegen
  Entschädigung nach § 60 Abs 5 anerkennt, muss sie nicht gerichtlich anfechten (OGH 23. 9. 2025, 9 ObA 28/25w,
  ECLI:AT:OGH0002:2025:009OBA00028.25W.0923.000: »Dass ein Vertragsbediensteter seine Entschädigungsansprüche nach Anerkennung der Entlassung innerhalb eines Monats gerichtlich geltend machen müsste, sieht jedoch der Wortlaut des NÖ LVBG nicht vor«;
  `entschaedigungAusgeschlossen`). Ob die Anerkennung selbst innerhalb des Monats erklärt werden muss, ließ der OGH offen.

## Nicht modelliert

* Vertragslehrer des Entlohnungsschemas II L: § 69 Abs 5 NÖ LVBG nimmt sie von § 61 Abs 2 lit f und § 62 aus. Die Funktionen setzen voraus,
  dass die Person nicht darunter fällt.
* § 60 Abs 1 lit a bis e und g (Einvernehmen, Übernahme, Dienstverhinderung von einem Jahr, nicht angenommenes Angebot, Tod), Abs 2 und 3.
* § 63 Abs 2 Satz 3 (Unterbrechung der Fünf-Werktage-Frist), § 25 Abs 3 (Höhe der Entschädigung).

-/

-- Modultabelle: §§ 60, 61 Abs 2 und 3, 62, 63 NÖ LVBG (Altersende, Kündigungsgründe, Entlassung, Fristende, Anfechtung, Auflösung kraft Gesetzes) | `noeEnde_altersende_grenzen`, `noeEnde_nach_frist_wirksam`, `noeEnde_verlust_tafel`

namespace AustrianLawLean.NOeLVBG.Beendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Kuendigungstermin

/-! ## § 61 Abs 2: Kündigungsgründe -/

/-- Die lit des § 61 Abs 2 mit den Tatsachen, die der Text nennt. -/
inductive Grund where
  /-- lit a: gröbliche Pflichtverletzung; nicht, wenn die Entlassung in Frage kommt. -/
  | a (groeblich : Wertung) (entlassungInFrage : Bool)
  /-- lit b: Arbeitserfolg trotz Ermahnungen nicht erreicht; nicht, wenn die Entlassung in Frage kommt. -/
  | b (erfolgFehlt : Wertung) (ermahnt entlassungInFrage : Bool)
  /-- lit c: vereinbarte Prüfung nicht rechtzeitig und mit Erfolg. -/
  | c (vereinbart rechtzeitigErfolgreich : Bool)
  /-- lit d: handlungsunfähig. -/
  | d (handlungsunfaehig : Bool)
  /-- lit e: abträgliches Verhalten; nicht, wenn die Entlassung in Frage kommt. -/
  | e (abtraeglich : Wertung) (entlassungInFrage : Bool)
  /-- lit f: unkündbar, Anfallsalter am Ende erreicht. -/
  | f (unkuendbar : Bool) (anfall ende : Datum)
  /-- lit g: unkündbar, 65. Lebensjahr vollendet und öffentlich-rechtliche Pension (Anspruch oder erfolgreich geltend machbar). -/
  | g (unkuendbar : Bool) (alter65 : Bool) (pension : Wertung)
  /-- lit h: Organisationsänderung; Ausschluss bei 50 Jahren und zehn Dienstjahren zum Ende. -/
  | h (aenderungNotwendig : Wertung) (geburt dienstbeginn ende : Datum)
  /-- lit i: Verstoß gegen das Verhüllungsverbot trotz Ermahnung; es gibt sie seit 17. 6. 2025. -/
  | i (verstoss : Wertung) (ermahnt : Bool) (kuendigungAm : Datum)

/-- Am Ende des Tages `ende` das 50. Lebensjahr vollendet? Am Vortag des Geburtstags `offen`. -/
def hat50 (geburt ende : Datum) : Wertung :=
  if Datum.le (geburt.plusJahre 50) ende then .ja
  else if ende = (geburt.plusJahre 50).vortag then .offen else .nein

/-- Trägt der Grund? `nein` heißt nur: diese lit nicht. -/
def traegt : Grund → Wertung
  | .a w e => if e then .nein else w
  | .b w ermahnt e => if e || !ermahnt then .nein else w
  | .c vereinbart ok => if vereinbart && !ok then .ja else .nein
  | .d h => if h then .ja else .nein
  | .e w en => if en then .nein else w
  | .f unkuendbar anfall ende => if Datum.le anfall ende then (if unkuendbar then .ja else .offen) else .nein
  | .g unkuendbar alt pension => if alt then (if unkuendbar then pension else Wertung.und .offen pension) else .nein
  | .h w geburt beginn ende =>
      if zehnJahreVoll beginn ende then
        match hat50 geburt ende with
        | .ja => .nein
        | .nein => w
        | .offen => match w with | .nein => .nein | _ => .offen
      else w
  | .i w ermahnt am => if ermahnt && Datum.le ⟨2025, 6, 17⟩ am then w else .nein

/-- Als `grundVorliegend` für `NOeLVBG.Kuendigung`: die Aufzählung ist nicht erschöpfend, daher nie „nein“. -/
def grundAus (g : Grund) : Wertung := if traegt g = .ja then .ja else .offen

/-- `grundAus` für eine Kündigung am Tag `stichtag`; vor dem 16. 6. 2025 `none` (frühere Fassungen nicht verglichen). -/
def grundAusAm (stichtag : Datum) (g : Grund) : Option Wertung :=
  if Datum.lt stichtag ⟨2025, 6, 16⟩ then none else some (grundAus g)

/-! ## § 63 Abs 2 und § 60 Abs 4, 5: Entlassung -/

/-- Die lit des § 63 Abs 2. -/
inductive Entlassungsgrund where
  /-- lit a: Aufnahme erschlichen; die Umstände hätten sie ausgeschlossen. -/
  | a (unwahr haetteAusgeschlossen : Bool)
  /-- lit b: besonders schwere Verletzung, Vertrauensunwürdigkeit. -/
  | b (w : Wertung)
  /-- lit c: erhebliche Vernachlässigung oder Fernbleiben ohne wichtigen Grund. -/
  | c (w : Wertung)
  /-- lit d: Weigerung. -/
  | d (w : Wertung)
  /-- lit e: unzulässige Nebenbeschäftigung, trotz Weisung nicht aufgegeben. -/
  | e (unzulaessig : Wertung) (weisung aufgegeben : Bool)
  /-- lit f: ärztliches Zeugnis arglistig beschafft oder missbräuchlich verwendet. -/
  | f (w : Wertung)

/-- Trägt der Entlassungsgrund? -/
def traegtEntlassung : Entlassungsgrund → Wertung
  | .a u h => if u && h then .ja else .nein
  | .b w => w
  | .c w => w
  | .d w => w
  | .e u weisung aufgegeben => if !weisung || aufgegeben then .nein else u
  | .f w => w

/-- Folge einer ausgesprochenen Entlassung. -/
inductive Folge where
  /-- Entlassung wirksam. -/
  | entlassung
  /-- Gilt als Kündigung (§ 60 Abs 4). -/
  | alsKuendigung
  /-- Rechtsunwirksam (§ 60 Abs 4). -/
  | unwirksam
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 60 Abs 4 Satz 2; es zählt nur der **angeführte** Entlassungsgrund. `stichtag` = Tag der Entlassung; vor dem 17. 8. 2021 `none`. -/
def entlassungFolge (stichtag : Datum) (entlassungsgrund angefuehrtIstKuendigungsgrund : Wertung) : Option Folge :=
  if Datum.lt stichtag ⟨2021, 8, 17⟩ then none else some <|
    match entlassungsgrund, angefuehrtIstKuendigungsgrund with
    | .ja, _ => .entlassung
    | .nein, .ja => .alsKuendigung
    | .nein, .nein => .unwirksam
    | _, _ => .offen

/-- § 60 Abs 5: Eine rechtsunwirksame Kündigung oder Entlassung kann die oder der Bedienstete gegen Entschädigung als wirksam
anerkennen; bei den anderen Folgen gibt es nichts anzuerkennen. -/
def anerkennbar : Folge → Bool
  | .unwirksam => true
  | _ => false

/-! ## § 61 Abs 3 und § 63 Abs 6: Anfechtung -/

/-- Letzter Tag der Anfechtung: ein Monat nach dem Zugang (§ 61 Abs 3 Kündigung, § 63 Abs 6 Entlassung). Vor dem 16. 6. 2025 `none`: Abs 3 ist erst ab der an diesem Tag geltenden Fassung des § 61 (LNO40058430) verglichen; er ist
dort wortgleich mit LNO40078206. -/
def anfechtungsEnde (zugang : Datum) : Option Ende :=
  if Datum.lt zugang ⟨2025, 6, 16⟩ then none else some (monatsfrist zugang 1)

/-- Wirkt die Beendigung endgültig? Nicht angefochten bis zum Ende: ja, auch wenn sie rechtsunwirksam war; die Entschädigung nach
§ 25 Abs 3 entfällt dann, außer die Erklärung wurde gegen Entschädigung anerkannt (`entschaedigungAusgeschlossen`). `nein` = noch nicht endgültig. Gilt für die Kündigung nach § 61 Abs 1 und die Entlassung nach § 63 Abs 2;
`rechtzeitigAngefochten` heißt: innerhalb der Frist bei Gericht. -/
def endgueltigWirksam (zugang : Datum) (rechtzeitigAngefochten : Bool) (heute : Datum) : Option Wertung :=
  (anfechtungsEnde zugang).map fun e =>
    if rechtzeitigAngefochten then .nein
    else match e.rechtzeitig (Datum.toTag heute) with
      | .ja => .nein
      | .nein => .ja
      | .offen => .offen

/-! ## § 60 Abs 5: Ausschluss der Entschädigung -/

/-- Welche Erklärung des Dienstgebers beendet hat. -/
inductive Erklaerung where
  | entlassung
  | kuendigung
  deriving DecidableEq, Repr

/-- § 61 Abs 3 und § 63 Abs 6 Satz 2 mit § 60 Abs 5: Schließt die nicht angefochtene Erklärung die Entschädigung nach § 25 Abs 3 aus?
`ja` = ausgeschlossen. `anerkannt` ist der Tag, an dem die oder der Bedienstete die rechtsunwirksame Erklärung gegen Entschädigung
anerkannt hat (`none`: nie); `angefochten` heißt fristgerecht bei Gericht.
* Angefochten oder die Monatsfrist läuft noch: nicht ausgeschlossen (§ 61 Abs 3, § 63 Abs 6).
* Anerkennung einer Entlassung bis zum Ende der Monatsfrist: nicht ausgeschlossen (OGH 9 ObA 28/25w).
* Anerkennung danach: offen (vom OGH nicht entschieden). Anerkennung einer Kündigung: offen (Übertragung der Entscheidung als Analogie).
* Ohne Anerkennung: ausgeschlossen erst, wenn die Frist ohne Anfechtung abgelaufen ist.
`none` vor dem 16. 6. 2025 (wie `anfechtungsEnde`). -/
def entschaedigungAusgeschlossen (art : Erklaerung) (zugang : Datum) (angefochten : Bool) (anerkannt : Option Datum) (heute : Datum) :
    Option Wertung :=
  (anfechtungsEnde zugang).map fun e =>
    if angefochten then .nein
    else match e.rechtzeitig (Datum.toTag heute), anerkannt with
      | .ja, _ => .nein
      | _, some a =>
          match art, e.rechtzeitig (Datum.toTag a) with
          | .entlassung, .ja => .nein
          | _, _ => .offen
      | .nein, none => .ja
      | .offen, none => .offen

/-- Ohne Anerkennung stimmt der Ausschluss mit dem Wirksamwerden überein (`endgueltigWirksam`). -/
theorem ausschluss_ohne_anerkennung (art : Erklaerung) (zugang : Datum) (angefochten : Bool) (heute : Datum) :
    entschaedigungAusgeschlossen art zugang angefochten none heute = endgueltigWirksam zugang angefochten heute := by
  unfold entschaedigungAusgeschlossen endgueltigWirksam
  congr 1
  funext e
  cases angefochten <;> cases e.rechtzeitig (Datum.toTag heute) <;> rfl

/-- Eine angefochtene Erklärung schließt nie aus, auch nach einer Anerkennung (§ 61 Abs 3). -/
example : entschaedigungAusgeschlossen .kuendigung ⟨2027, 2, 7⟩ true (some ⟨2027, 2, 20⟩) ⟨2027, 4, 1⟩ = some .nein := by
  decide +kernel
/-- Solange die Monatsfrist läuft, ist noch nichts ausgeschlossen. -/
example : entschaedigungAusgeschlossen .kuendigung ⟨2027, 2, 7⟩ false (some ⟨2027, 2, 20⟩) ⟨2027, 2, 21⟩ = some .nein := by
  decide +kernel

example : entschaedigungAusgeschlossen .entlassung ⟨2027, 2, 7⟩ false (some ⟨2027, 2, 20⟩) ⟨2027, 4, 1⟩ = some .nein := by
  decide +kernel
example : entschaedigungAusgeschlossen .entlassung ⟨2027, 2, 7⟩ false (some ⟨2027, 3, 20⟩) ⟨2027, 4, 1⟩ = some .offen := by
  decide +kernel
example : entschaedigungAusgeschlossen .kuendigung ⟨2027, 2, 7⟩ false (some ⟨2027, 2, 20⟩) ⟨2027, 4, 1⟩ = some .offen := by
  decide +kernel
example : entschaedigungAusgeschlossen .entlassung ⟨2027, 2, 7⟩ false none ⟨2027, 4, 1⟩ = some .ja := by decide +kernel
example : entschaedigungAusgeschlossen .entlassung ⟨2027, 2, 7⟩ true none ⟨2027, 4, 1⟩ =
    endgueltigWirksam ⟨2027, 2, 7⟩ true ⟨2027, 4, 1⟩ := ausschluss_ohne_anerkennung _ _ _ _

/-! ## § 62: Fristende und Sonderurlaub -/

/-- § 62 Abs 1 Satz 2: Ende der Kündigungsfrist ab Zugang. -/
def fristende (zugang : Datum) (f : NOeLVBG.Kuendigung.Frist) : Option Ende :=
  if Datum.lt zugang ⟨2015, 1, 1⟩ then none else some <|
    match f with
    | .wochen n => endeWochen zugang n
    | .monate n => .am (Datum.toTag (endeMonate zugang n))

/-- § 62 Abs 2: mindestens ein Fünftel der vereinbarten Wochenarbeitszeit (in Minuten), bei Kündigung durch den Dienstgeber auf Ansuchen. -/
def sonderurlaubMinuten (durchDienstgeber ansuchen : Bool) (wochenarbeitsMinuten : Nat) : Nat :=
  if durchDienstgeber && ansuchen then (wochenarbeitsMinuten + 4) / 5 else 0

/-! ## § 60 Abs 1 lit f: Ende nach Alter -/

/-- Der 31. Dezember des Jahres, in dem das Lebensjahr `jahre` vollendet wird (Geburtstagsjahr). `none` bei Geburt am 1. Jänner: offen. -/
def jahresende (geburt : Datum) (jahre : Nat) : Option Datum :=
  if geburt.monat = 1 ∧ geburt.tag = 1 then none else some ⟨geburt.jahr + jahre, 12, 31⟩

/-- § 60 Abs 1 lit f. `anspruchAb` ist der Tag, an dem der Anspruch auf Leistungen der Pensionsversicherung entsteht (`none`: nie).
Liegt er bis zum Ende des 65er-Jahres, endet das Verhältnis mit diesem Jahresende; sonst mit dem Ende des Monats, in dem er entsteht,
spätestens mit dem Ende des 68er-Jahres. `none`: nicht gerechnet (Geburt am 1. Jänner oder Ende vor dem 16. 6. 2025). -/
def altersende (geburt : Datum) (anspruchAb : Option Datum) : Option Datum :=
  match jahresende geburt 65, jahresende geburt 68 with
  | some j65, some j68 =>
      let e : Datum := match anspruchAb with
        | some a =>
            if Datum.le a j65 then j65
            else let m := monatsende a
              if Datum.le m j68 then m else j68
        | none => j68
      if Datum.lt e ⟨2025, 6, 16⟩ then none else some e
  | _, _ => none

/-! ## § 63 Abs 3 und 4: Auflösung kraft Gesetzes -/

/-- § 63 Abs 3: Löst das rechtskräftige Urteil auf? Die bedingte Nachsicht der Rechtsfolge ändert nichts (Abs 3 letzter Satz); der
Parameter dazu ist deshalb absichtlich ohne Wirkung. `none`, wenn schon eine Entlassung gewirkt hat. -/
def urteilLoestAuf (entlassungBeiBeamten _bedingtNachgesehen bereitsEntlassen : Bool) : Option Bool :=
  if bereitsEntlassen then none else some entlassungBeiBeamten

/-- § 63 Abs 4: Löst der Verlust einer Staatsangehörigkeit auf? `vorbehalten` = Verwendung nach § 9 Abs 1; `verlorenAt` = die österreichische ging verloren,
sonst sagt `verlorenErfasst`, ob die verlorene die eines vom § 4 Abs 1 erfassten Landes war (der Verlust einer anderen löst nichts auf); `restAt`, `restErfasst` = was
nach dem Verlust bleibt (österreichisch beziehungsweise ein vom § 4 Abs 1 erfasstes Land). Eine Nachsicht wie im oberösterreichischen
Gesetz nennt der Text nicht. -/
def verlustLoestAuf (vorbehalten verlorenAt verlorenErfasst restAt restErfasst : Bool) : Bool :=
  if vorbehalten then verlorenAt
  else if verlorenAt then !restErfasst
  else verlorenErfasst && !(restErfasst || restAt)

/-! ## Sätze -/

/-- Ausgewiesen (folgt aus der Definition von `grundAus`): Kein Grund allein führt zu „nein“. -/
theorem noeEnde_grund_nie_nein (g : Grund) : grundAus g ≠ .nein := by unfold grundAus; split <;> decide

/-- lit f und g: bei Unkündbaren trägt der Grund, bei anderen ist er offen; lit h schließt mit 50 Jahren und zehn Dienstjahren aus; lit i nur nach Ermahnung. -/
theorem noeEnde_gruende_beispiele :
    traegt (.f false ⟨2020, 1, 1⟩ ⟨2027, 1, 31⟩) = .offen ∧ traegt (.f false ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩) = .nein ∧
    traegt (.f true ⟨2020, 1, 1⟩ ⟨2027, 1, 31⟩) = .ja ∧
    traegt (.g false true .ja) = .offen ∧ traegt (.g false true .nein) = .nein ∧
    traegt (.g true true .ja) = .ja ∧ traegt (.g true false .ja) = .nein ∧
    traegt (.h .ja ⟨1970, 1, 1⟩ ⟨2010, 1, 1⟩ ⟨2027, 6, 30⟩) = .nein ∧
    traegt (.h .ja ⟨1985, 1, 1⟩ ⟨2010, 1, 1⟩ ⟨2027, 6, 30⟩) = .ja ∧
    traegt (.i .ja false ⟨2027, 1, 1⟩) = .nein ∧ traegt (.i .ja true ⟨2025, 6, 17⟩) = .ja ∧
    traegt (.i .ja true ⟨2025, 6, 16⟩) = .nein ∧ grundAusAm ⟨2025, 6, 15⟩ (.d true) = none ∧
    grundAusAm ⟨2025, 6, 16⟩ (.d true) = some .ja ∧ traegt (.b .ja false false) = .nein := by decide

/-- Entlassungsgründe lit a und e: beide Bedingungen nötig. -/
theorem noeEnde_entlassungsgruende :
    traegtEntlassung (.a true false) = .nein ∧ traegtEntlassung (.a true true) = .ja ∧
    traegtEntlassung (.e .ja false false) = .nein ∧ traegtEntlassung (.e .ja true true) = .nein ∧
    traegtEntlassung (.e .ja true false) = .ja := by decide

/-- § 60 Abs 4 und 5: nur die rechtsunwirksame Entlassung ist anerkennbar. -/
theorem noeEnde_entlassungFolge_tafel :
    entlassungFolge ⟨2027, 1, 1⟩ .nein .ja = some .alsKuendigung ∧ entlassungFolge ⟨2027, 1, 1⟩ .nein .nein = some .unwirksam ∧
    entlassungFolge ⟨2027, 1, 1⟩ .ja .nein = some .entlassung ∧ entlassungFolge ⟨2021, 8, 16⟩ .ja .ja = none ∧
    anerkennbar .unwirksam = true ∧ anerkennbar .alsKuendigung = false ∧ anerkennbar .entlassung = false := by decide

/-- Zugang am 7. Februar 2027: die Monatsfrist endet am Montag, dem 8. März. Am Tag danach ist die Beendigung endgültig. -/
theorem noeEnde_nach_frist_wirksam :
    endgueltigWirksam ⟨2027, 2, 7⟩ false ⟨2027, 3, 8⟩ = some .nein ∧ endgueltigWirksam ⟨2027, 2, 7⟩ false ⟨2027, 3, 9⟩ = some .ja ∧
    endgueltigWirksam ⟨2027, 2, 7⟩ true ⟨2027, 3, 9⟩ = some .nein ∧ endgueltigWirksam ⟨2025, 6, 15⟩ false ⟨2027, 1, 1⟩ = none := by
  decide +kernel

/-- § 62: zwei Wochen ab Mittwoch, dem 3. März 2027, und drei Monate ab 1. April. -/
theorem noeEnde_fristende_beispiele :
    fristende ⟨2027, 3, 3⟩ (.wochen 2) = some (.offen (Datum.toTag ⟨2027, 3, 17⟩) (Datum.toTag ⟨2027, 3, 21⟩)) ∧
    fristende ⟨2027, 4, 1⟩ (.monate 3) = some (.am (Datum.toTag ⟨2027, 7, 31⟩)) := by decide

/-- Ein Fünftel von 40 Stunden sind 8 Stunden; aufgerundet bei Rest. -/
theorem noeEnde_sonderurlaub_beispiele :
    sonderurlaubMinuten true true 2400 = 480 ∧ sonderurlaubMinuten true true 2401 = 481 ∧ sonderurlaubMinuten false true 2400 = 0 ∧
    sonderurlaubMinuten true false 2400 = 0 := by decide

/-- lit f: Geburt 2. Juni 1962: Anspruch vorhanden, Ende 31. Dezember 2027; entsteht er erst im März 2028, dann mit 31. März 2028; ohne
Anspruch spätestens mit Ende 2030. Am 1. Jänner Geborene sind offen. -/
theorem noeEnde_altersende_grenzen :
    altersende ⟨1962, 6, 2⟩ (some ⟨2027, 12, 31⟩) = some ⟨2027, 12, 31⟩ ∧
    altersende ⟨1962, 6, 2⟩ (some ⟨2028, 1, 1⟩) = some ⟨2028, 1, 31⟩ ∧
    altersende ⟨1962, 6, 2⟩ (some ⟨2028, 3, 15⟩) = some ⟨2028, 3, 31⟩ ∧
    altersende ⟨1962, 6, 2⟩ (some ⟨2031, 6, 1⟩) = some ⟨2030, 12, 31⟩ ∧
    altersende ⟨1962, 6, 2⟩ none = some ⟨2030, 12, 31⟩ ∧ altersende ⟨1962, 1, 1⟩ none = none ∧
    altersende ⟨1950, 6, 2⟩ none = none := by decide

/-- § 63 Abs 4: in vorbehaltener Verwendung genügt der Verlust der österreichischen Staatsbürgerschaft, sonst nicht. -/
theorem noeEnde_verlust_tafel :
    verlustLoestAuf true true false false true = true ∧ verlustLoestAuf false true false false true = false ∧
    verlustLoestAuf false true false false false = true ∧ verlustLoestAuf false false true true false = false ∧
    verlustLoestAuf false false true false false = true ∧ verlustLoestAuf true false true true true = false ∧
    verlustLoestAuf false false false false false = false := by decide

/-- § 63 Abs 3 letzter Satz: Die bedingte Nachsicht ist unerheblich (ausgewiesen: entfaltet nur die Definition). -/
theorem noeEnde_nachsicht_unerheblich (e b : Bool) : urteilLoestAuf e true b = urteilLoestAuf e false b := rfl

/-- Nach wirksamer Entlassung bleibt nichts aufzulösen. -/
theorem noeEnde_urteil_beispiele :
    urteilLoestAuf true true false = some true ∧ urteilLoestAuf false true false = some false ∧
    urteilLoestAuf true false true = none := by decide

end AustrianLawLean.NOeLVBG.Beendigung
