import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Wer hat Anspruch auf Hilfe zur Sicherung des Lebensbedarfes? (§§ 5 bis 8 Salzburger Sozialhilfegesetz)

Fassung: RIS, Stand 27. Dezember 2026, CC BY 4.0. Salzburger Sozialhilfegesetz (S.SHG, LGBl. Nr. 19/1975, Gesetzesnummer `10000242`).
Dokumentnummern: § 5 `LSB40011858` (ab 1. September 2010), § 6 `LSB40031123` (ab 17. Juli 2026), § 7 `LSB12002799` (ab 1. Jänner 1992),
§ 8 `LSB40024114` (ab 1. Jänner 2021).

Den Lebensunterhalt und das Wohnen regelt für die meisten heute das Salzburger Sozialunterstützungsgesetz (SUG); dieses Gesetz hilft
dabei nur, wer dort keinen Anspruch hat (§ 6 Abs 1a S.SHG).

Zitate (wörtlich, Auszüge):
* **§ 5 Satz 1:** „Auf die Hilfe zur Sicherung des Lebensbedarfes hat der Hilfesuchende einen Rechtsanspruch; auf soziale Dienste
  besteht kein solcher Anspruch.“
* **§ 6 Abs 1a:** „Kein Anspruch besteht für Hilfesuchende, die Anspruch auf Sozialunterstützungsleistungen gemäß dem Salzburger
  Sozialunterstützungsgesetz (SUG) haben.“
* **§ 6 Abs 3 Satz 1:** „Leistungen nach diesem Gesetz stehen grundsätzlich nur österreichischen Staatsbürgerinnen und Staatsbürgern zu.“
* **§ 6 Abs 4 Z 1:** „nicht erwerbstätige Bürgerinnen und Bürger einer Vertragspartei des Abkommens über den Europäischen
  Wirtschaftsraum oder der Schweizer Eidgenossenschaft und deren Familienangehörige, jeweils in den ersten drei Monaten ihres
  Aufenthalts im Inland;“
* **§ 7 Satz 2:** „Zuwendungen der freien Wohlfahrtspflege sowie der Familienförderung des Landes sind dabei aber nicht zu
  berücksichtigen.“
* **§ 8 Abs 1:** „Die Hilfe ist nur insoweit zu gewähren, als der Einsatz des Einkommens einschließlich der pflegebezogenen
  Geldleistungen des Hilfesuchenden nicht ausreicht, um den Lebensbedarf (§ 10) zu sichern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 6 wird in der Fassung ab 17. Juli 2026 gerechnet. Zwischen 1. Oktober 2022 (§ 61 Abs 16) und 16. Juli 2026 lautete er gleich, nur ohne lit d
(„Art 50 EUV“) des Abs 3 Z 2: Für diese Zeit ist das Ergebnis eines Art-50-Titels `offen`, für alle anderen Stati wird gerechnet. Vor
dem 1. Oktober 2022 fehlte die Z 6 des Abs 3 (Minderjährige); davor ist das Ergebnis `offen`. Die Erweiterung des Abs 4 Z 3 auf
§ 5 Abs 3 Z 6 des Grundversorgungsgesetzes gilt seit 1. November 2022; für Schutzbedürftige ist der Oktober 2022 `offen`. § 8 Abs 1 gilt in dieser Fassung seit
1. Jänner 2021; davor zählte auch das verwertbare Vermögen (`LSB40007234`), `hilfeHoechstens` gibt dafür `none`.

## Rechtsprechung

Abgefragt am 27. 12. 2026, `judikatur "SHG Slbg 1975 §6" --gericht Vwgh` (70 Treffer, 50 gelesen) und `§8` (38 Treffer):

* **VwGH 2. 5. 2005, 2003/10/0213** (ECLI:AT:VWGH:2005:2003100213.X01): Eine Hilfe durch andere schließt den Anspruch nur aus,
  wenn sie im erforderlichen Ausmaß tatsächlich geleistet wird; gleich gestellt ist eine vertraglich leicht und rechtzeitig
  durchsetzbare Forderung (…X02). `andereHilfe`.
* **VwGH 24. 10. 2017, Ra 2017/10/0107** (ECLI:AT:VWGH:2017:RA2017100107.L01): Maßgeblich ist, dass der Bedarf tatsächlich gedeckt
  wird, auch wenn Dritte freiwillig leisten. `andereHilfe`.
* **VwGH 27. 2. 2002, 98/03/0130** (ECLI:AT:VWGH:2002:1998030130.X01): Die Hilfe auf Antrag kann nur für die Zukunft gewährt werden
  (Überblick, nicht modelliert; vgl. auch Ra 2017/10/0190, grundsätzlich situationsbezogen).

## Befunde

* **Unionsbürger in den ersten drei Monaten (`eu_neu_ausgeschlossen`):** Wer ein unionsrechtliches Aufenthaltsrecht hat, ist nach
  Abs 3 Z 1 gleichgestellt, nach Abs 4 Z 1 aber als nicht Erwerbstätiger in den ersten drei Monaten ausgeschlossen. Das Modell lässt
  den Ausschluss des Abs 4 vorgehen (Wortlaut: ‚haben insbesondere keinen Anspruch‘).
* **Minderjährige (`minderjaehrig_nur_soziale_dienste`):** Die Gleichstellung des Abs 3 Z 6 erfasst Personen ohne andere Gleichstellung
  nur für Leistungen des 5. Abschnitts (soziale Dienste), nicht für die Hilfe zur Sicherung des Lebensbedarfes.

## Nicht modelliert

* @nicht-modelliert p6/abs2: Antragsgrundsatz und amtswegige Hilfe (‚auf Grund besonderer Umstände nicht zumutbar‘ ist eine Wertung,
  die Form der Antragstellung eine Verfahrensfrage).
* Belassung eines Betrages in Heimen (§ 8 Abs 2): Höhe durch Verordnung, gerechnet in `SbgSHG.Heim.heimgeld`.
* @nicht-modelliert p8/abs3: Verordnungsermächtigung; welche Einkünfte außer Betracht bleiben, steht in der Verordnung, die nicht
  Teil dieses Moduls ist. Das Einkommen ist deshalb die schon bereinigte Eingabe.
* § 2 Abs 1 Satz 3 (der Einsatz eigener Mittel darf die Notlage nicht verschlechtern) und § 3 (vorbeugende Hilfe und
  Fortsetzung nach der Notlage): `anspruch` prüft nur die bestehende Notlage, `bedarfGedeckt` sagt über diese Fälle nichts.
* Der Lebensbedarf selbst (§§ 10, 11, 13, 14) und die weiteren Ausschlussgründe, die Abs 4 mit ‚insbesondere‘ offen lässt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 8 S.SHG (Anspruch, Sozialunterstützung, Gleichstellung von Fremden, Subsidiarität, Einkommen) | `eu_neu_ausgeschlossen`, `minderjaehrig_nur_soziale_dienste`, `hilfe_hoechstens_bedarf`

namespace AustrianLawLean.SbgSHG.Leistungsanspruch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Aufenthaltsstatus nach § 6 Abs 3 (Z 1 bis 5; `sonstige` erfüllt keine davon). -/
inductive Status where
  /-- Österreichische Staatsbürgerschaft (Abs 3 Satz 1). -/
  | oesterreich
  /-- Unionsrechtliches Aufenthaltsrecht (Abs 3 Z 1). -/
  | unionsrecht
  /-- Daueraufenthalt-EU nach § 45 NAG (Z 2 lit a). -/
  | daueraufenthaltEU
  /-- Familienangehöriger nach § 47 Abs 2 NAG (Z 2 lit b). -/
  | familienangehoeriger
  /-- Daueraufenthalt-EU eines anderen Staates mit Titel nach § 49 NAG (Z 2 lit c). -/
  | daueraufenthaltAndererStaat
  /-- Aufenthaltstitel „Art 50 EUV“ (Z 2 lit d). -/
  | artikel50
  /-- Asylberechtigt nach § 3 AsylG 2005 (Z 3). -/
  | asylberechtigt
  /-- Fürsorgeabkommen mit Deutschland (Z 4). -/
  | deutschesAbkommen
  /-- Staatenlos (Z 5). -/
  | staatenlos
  /-- Keine der Z 1 bis 5. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 6. `offen` heißt: Das Modell rechnet den Zeitraum oder Status nicht. -/
inductive Ergebnis where
  /-- Anspruch. -/
  | anspruch
  /-- Der Lebensbedarf ist aus eigenen Mitteln oder durch andere gedeckt (Abs 1). -/
  | bedarfGedeckt
  /-- Kein Aufenthalt im Land Salzburg (Abs 1). -/
  | nichtInSalzburg
  /-- Anspruch auf Sozialunterstützung (Abs 1a). -/
  | sozialunterstuetzung
  /-- Weder österreichisch noch gleichgestellt (Abs 3). -/
  | nichtGleichgestellt
  /-- Ausgeschlossen nach Abs 4. -/
  | ausgeschlossen
  /-- Vom Modell nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Antrag auf Hilfe zur Sicherung des Lebensbedarfes. Alle Felder sind Pflichtfelder. -/
structure Lage where
  /-- Aufenthalt im Land Salzburg. -/
  inSalzburg : Bool
  /-- Anspruch auf Leistungen nach dem Salzburger Sozialunterstützungsgesetz. -/
  sugAnspruch : Bool
  /-- Kann den Lebensbedarf (samt unterhaltsberechtigten Angehörigen) nicht oder nicht ausreichend selbst decken. -/
  eigeneKraefteReichenNicht : Bool
  /-- Erhält ihn auch nicht von anderen Personen oder Einrichtungen (nach § 7, `andereHilfe`). -/
  keineHilfeVonAnderen : Bool
  /-- Aufenthaltsstatus. -/
  status : Status
  /-- Rechtmäßiger Aufenthalt im Bundesgebiet nach § 31 FPG (bei österreichischer Staatsbürgerschaft unerheblich). -/
  rechtmaessig : Bool
  /-- Minderjährig (noch nicht 18). -/
  unter18 : Bool
  /-- Erfüllt die Voraussetzungen für Leistungen der Grundversorgung (Abs 3 Z 6). -/
  grundversorgung : Bool
  /-- Nicht erwerbstätiger EWR- oder Schweizer Bürger (oder Angehöriger) in den ersten drei Monaten (Abs 4 Z 1). -/
  euNeuNichtErwerbstaetig : Bool
  /-- Durfte mit Visum oder visumfrei einreisen (§§ 15 iVm 31 FPG; Abs 4 Z 2). -/
  visumEinreise : Bool
  /-- Schutzbedürftiger Fremder nach § 5 Abs 3 Z 1 bis 4 und 6 Grundversorgungsgesetz (Abs 4 Z 3). -/
  schutzbeduerftig : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 3: österreichisch oder gleichgestellt (Z 1 bis 5, mit rechtmäßigem Aufenthalt). -/
def gleichgestelltZ1bis5 (s : Status) (rechtmaessig : Bool) : Bool :=
  match s with
  | .oesterreich => true
  | .sonstige => false
  | _ => rechtmaessig

/-- § 6 Abs 3 Z 6: Gleichstellung Minderjähriger, nur für Leistungen des 5. Abschnitts. `dienste` sagt, ob es um soziale Dienste geht. -/
def minderjaehrigGleichgestellt (l : Lage) (dienste : Bool) : Bool :=
  !gleichgestelltZ1bis5 l.status l.rechtmaessig && dienste && l.unter18 && !l.grundversorgung && l.rechtmaessig

/-- § 6 Abs 4: Ausschlüsse (nicht für österreichische Staatsbürger und nicht für die Personen des Abs 3 Z 6). Z 2 greift nur, wenn
    die Voraussetzungen des Abs 3 fehlen. -/
def ausschluss (l : Lage) (dienste : Bool) : Bool :=
  l.status != .oesterreich && !minderjaehrigGleichgestellt l dienste &&
    (l.euNeuNichtErwerbstaetig || (l.visumEinreise && !gleichgestelltZ1bis5 l.status l.rechtmaessig) || l.schutzbeduerftig)

/-- Neue Fassung des § 6 (Abs 3 Z 6 vorhanden, § 61 Abs 16). -/
def abOktober2022 : Datum := ⟨2022, 10, 1⟩

/-- Abs 4 Z 3 erfasst auch § 5 Abs 3 Z 6 des Grundversorgungsgesetzes. -/
def abNovember2022 : Datum := ⟨2022, 11, 1⟩

/-- Fassung mit Abs 3 Z 2 lit d (Art 50 EUV). -/
def abJuli2026 : Datum := ⟨2026, 7, 17⟩

/-- § 6: Prüfung des Anspruchs auf Hilfe zur Sicherung des Lebensbedarfes am `stichtag`. Feststehende Ausschlussgründe (Ort,
    Sozialunterstützung, Ausschluss) gehen der Frage nach dem Bedarf vor.
    @key 10000242/p6/abs1
    @key 10000242/p6/abs1a
    @key 10000242/p6/abs3
    @key 10000242/p6/abs4 -/
def anspruch (stichtag : Datum) (l : Lage) : Ergebnis :=
  if stichtag.lt abOktober2022 then .offen
  else if !l.inSalzburg then .nichtInSalzburg
  else if l.sugAnspruch then .sozialunterstuetzung
  else if stichtag.lt abNovember2022 && l.status != .oesterreich && l.schutzbeduerftig then .offen
  else if !gleichgestelltZ1bis5 l.status l.rechtmaessig then .nichtGleichgestellt
  else if ausschluss l false then .ausgeschlossen
  else if l.eigeneKraefteReichenNicht && l.keineHilfeVonAnderen then
    if stichtag.lt abJuli2026 && l.status == .artikel50 then .offen else .anspruch
  else .bedarfGedeckt

/-- Ein österreichischer Antragsteller ohne Einkommen und ohne Sozialunterstützungsanspruch. -/
def musterLage : Lage :=
  { inSalzburg := true, sugAnspruch := false, eigeneKraefteReichenNicht := true, keineHilfeVonAnderen := true,
    status := .oesterreich, rechtmaessig := false, unter18 := false, grundversorgung := false,
    euNeuNichtErwerbstaetig := false, visumEinreise := false, schutzbeduerftig := false }

/-- Jeder Ausgang wird erreicht. -/
theorem anspruch_beispiele_sbgshg :
    anspruch ⟨2026, 12, 1⟩ musterLage = .anspruch ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with inSalzburg := false } = .nichtInSalzburg ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with sugAnspruch := true } = .sozialunterstuetzung ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with status := .sonstige, rechtmaessig := true } = .nichtGleichgestellt ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with status := .asylberechtigt, rechtmaessig := false } = .nichtGleichgestellt ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with status := .asylberechtigt, rechtmaessig := true } = .anspruch ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with keineHilfeVonAnderen := false } = .bedarfGedeckt ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with eigeneKraefteReichenNicht := false } = .bedarfGedeckt ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with visumEinreise := true, schutzbeduerftig := true } = .anspruch ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with status := .asylberechtigt, rechtmaessig := true, schutzbeduerftig := true } =
      .ausgeschlossen := by decide

/-- Zeitgrenzen: vor dem 1. Oktober 2022 `offen`; Schutzbedürftige im Oktober 2022 `offen`; der Art-50-Titel erst ab dem 17. Juli
    2026, ohne Art 50 verdrängt ihn ein feststehender Ausschluss. -/
theorem fassungen_grenze :
    anspruch ⟨2022, 9, 30⟩ musterLage = .offen ∧ anspruch ⟨2022, 10, 1⟩ musterLage = .anspruch ∧
    anspruch ⟨2022, 10, 31⟩ { musterLage with status := .asylberechtigt, rechtmaessig := true, schutzbeduerftig := true } = .offen ∧
    anspruch ⟨2022, 11, 1⟩ { musterLage with status := .asylberechtigt, rechtmaessig := true, schutzbeduerftig := true } =
      .ausgeschlossen ∧
    anspruch ⟨2026, 1, 1⟩ { musterLage with status := .artikel50, sugAnspruch := true } = .sozialunterstuetzung ∧
    anspruch ⟨2026, 7, 16⟩ { musterLage with status := .artikel50, rechtmaessig := true } = .offen ∧
    anspruch ⟨2026, 7, 17⟩ { musterLage with status := .artikel50, rechtmaessig := true } = .anspruch ∧
    anspruch ⟨2026, 7, 16⟩ { musterLage with status := .artikel50 } = .nichtGleichgestellt ∧
    anspruch ⟨2026, 7, 16⟩ { musterLage with status := .artikel50, rechtmaessig := true, euNeuNichtErwerbstaetig := true } =
      .ausgeschlossen := by decide

/-- § 6 Abs 4 Z 1: Unionsbürger mit unionsrechtlichem Aufenthaltsrecht sind in den ersten drei Monaten ausgeschlossen, wenn sie nicht
    erwerbstätig sind, danach nicht mehr aus diesem Grund. -/
theorem eu_neu_ausgeschlossen :
    anspruch ⟨2026, 12, 1⟩ { musterLage with status := .unionsrecht, rechtmaessig := true, euNeuNichtErwerbstaetig := true } =
      .ausgeschlossen ∧
    anspruch ⟨2026, 12, 1⟩ { musterLage with status := .unionsrecht, rechtmaessig := true } = .anspruch := by decide

/-- § 5 Satz 1: Rechtsanspruch nur auf die Hilfe zur Sicherung des Lebensbedarfes. `dienste` heißt soziale Dienste.
    @key 10000242/p5/t1/satz1
    @nicht-modelliert 10000242/p5/t1/satz2: Wahl der Leistungsform nach Wirtschaftlichkeit und Wirkung, Ermessen ohne berechenbare Regel -/
def rechtsanspruch (dienste : Bool) : Bool := !dienste

/-- Ausgewiesen (entfaltet nur die Definition): Kein Rechtsanspruch auf soziale Dienste, wohl aber auf die Hilfe zum Lebensbedarf. -/
theorem rechtsanspruch_nur_lebensbedarf : rechtsanspruch true = false ∧ rechtsanspruch false = true := by decide

/-- § 6 Abs 3 Z 6: Ob jemand für soziale Dienste oder die Hilfe zum Lebensbedarf gleichgestellt ist.
    @key 10000242/p6/abs3 -/
def gleichgestellt (l : Lage) (dienste : Bool) : Bool :=
  gleichgestelltZ1bis5 l.status l.rechtmaessig || minderjaehrigGleichgestellt l dienste

/-- Ein minderjähriger, rechtmäßig aufhältiger Fremder ohne andere Gleichstellung ist für soziale Dienste gleichgestellt, für die Hilfe
    zum Lebensbedarf nicht, und mit Grundversorgungsanspruch auch nicht für die Dienste. -/
theorem minderjaehrig_nur_soziale_dienste :
    gleichgestellt { musterLage with status := .sonstige, rechtmaessig := true, unter18 := true } true = true ∧
    gleichgestellt { musterLage with status := .sonstige, rechtmaessig := true, unter18 := true } false = false ∧
    gleichgestellt { musterLage with status := .sonstige, rechtmaessig := true, unter18 := true, grundversorgung := true } true =
      false ∧
    ausschluss { musterLage with status := .sonstige, rechtmaessig := true, unter18 := true, visumEinreise := true } true = false ∧
    ausschluss { musterLage with status := .sonstige, rechtmaessig := true, unter18 := true, visumEinreise := true } false = true := by
  decide

/-- §§ 6 Abs 1 und 7 mit VwGH 2003/10/0213 und Ra 2017/10/0107: Schließt die Hilfe eines anderen den Anspruch aus? Nur ‚soweit‘ sie
    reicht: `imAusmassGeleistet` heißt, der andere leistet tatsächlich im erforderlichen Ausmaß (auch freiwillig); eine Teilleistung
    ist `false`. Eine noch nicht geleistete Hilfe zählt, wenn sie aus gesetzlicher, statutarischer oder vertraglicher Regelung im
    erforderlichen Ausmaß leicht und rechtzeitig durchsetzbar ist. Freie Wohlfahrtspflege und Familienförderung des Landes zählen nicht.
    Die Kürzung um eine Teilleistung rechnet diese Funktion nicht.
    @key 10000242/p7/t1 -/
def andereHilfe (rechtsgrund imAusmassGeleistet leichtDurchsetzbar wohlfahrtOderFamilienfoerderung : Bool) : Bool :=
  !wohlfahrtOderFamilienfoerderung && (imAusmassGeleistet || (rechtsgrund && leichtDurchsetzbar))

/-- Beide Seiten: im erforderlichen Ausmaß geleistet oder so durchsetzbar schließt aus; eine bloße Teilleistung ohne Rechtsanspruch
    (zweite Stelle `false`), ein Anspruch auf dem Papier oder freie Wohlfahrtspflege nicht. -/
theorem andere_hilfe_grenzen :
    andereHilfe true true false false = true ∧ andereHilfe false true false false = true ∧ andereHilfe true false true false = true ∧
    andereHilfe false false false false = false ∧ andereHilfe true false false false = false ∧
    andereHilfe false false true false = false ∧ andereHilfe true true true true = false := by decide

/-- Beginn der geltenden Fassung des § 8. -/
def abJaenner2021 : Datum := ⟨2021, 1, 1⟩

/-- § 8 Abs 1: Höchstens die Lücke zwischen Lebensbedarf und Einkommen samt pflegebezogenen Geldleistungen (in Cent). `einkommen` ist
    das nach der Verordnung zu berücksichtigende Einkommen. Vor dem 1. Jänner 2021: `none` (damals auch Vermögen).
    @key 10000242/p8/abs1 -/
def hilfeHoechstens (stichtag : Datum) (bedarf einkommen pflegeleistungen : Nat) : Option Nat :=
  if stichtag.lt abJaenner2021 then none else some (bedarf - (einkommen + pflegeleistungen))

/-- Die Hilfe ist nie höher als der Bedarf, und mit genug Einkommen null. -/
theorem hilfe_hoechstens_bedarf (stichtag : Datum) (b e p h : Nat) (hh : hilfeHoechstens stichtag b e p = some h) :
    h ≤ b ∧ (b ≤ e + p → h = 0) := by
  unfold hilfeHoechstens at hh
  split at hh
  · cases hh
  · injection hh with hh
    omega

/-- Pflegegeld zählt als Einkommen (§ 8 Abs 1). -/
example : hilfeHoechstens ⟨2026, 1, 1⟩ 100000 60000 30000 = some 10000 ∧ hilfeHoechstens ⟨2020, 12, 31⟩ 100000 0 0 = none := by
  decide

/-- Anwendung des Satzes auf Zahlen. -/
example : (10000 : Nat) ≤ 100000 :=
  (hilfe_hoechstens_bedarf ⟨2026, 1, 1⟩ 100000 60000 30000 10000 (by decide)).1

end AustrianLawLean.SbgSHG.Leistungsanspruch
