import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Pflichten der Hebamme und vorläufige Untersagung (§§ 5, 6a, 8, 9, 22, 22a, 37, 42d HebG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Bundesgesetz über den Hebammenberuf (Hebammengesetz – HebG),
BGBl. Nr. 310/1994, Gesetzesnummer `10010804`. Dokumentnummern: § 5 (`NOR40156284`), § 6a (`NOR40217996`), § 8 (`NOR40156285`),
§ 9 (`NOR40156286`), § 22 (`NOR40179713`), § 22a (`NOR40204894`), § 37 (`NOR40156291`), § 42d (`NOR40156294`).

Zitate (am 25. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 5 Abs 2 HebG:** „Hebammen ist die Anwendung von Wehenmitteln oder wehenhemmenden Mitteln bei Gefahr im Verzug ohne ärztliche
  Anordnung erlaubt, wenn 1. ärztliche Hilfe nicht rechtzeitig erreichbar ist oder 2. die rechtzeitige Einweisung in eine Krankenanstalt
  nicht möglich ist.“
* **§ 6a Abs 2 HebG:** „Hebammen sind verpflichtet, unverzüglich der Sicherheitsbehörde Anzeige zu erstatten, wenn sich ihnen begründeter
  Verdacht einer Unterschiebung eines Kindes (§ 200 Strafgesetzbuch – StGB, BGBl. Nr. 60/1974) oder einer Aussetzung (§ 82 StGB) ergibt.“
* **§ 6a Abs 3 Z 2 HebG:** „die Anzeige im konkreten Fall die berufliche Tätigkeit beeinträchtigen würde, deren Wirksamkeit eines
  persönlichen Vertrauensverhältnisses bedarf, sofern nicht eine unmittelbare Gefahr für diese oder eine andere Person besteht, oder“
* **§ 8 Abs 1 HebG:** „Hebammen haben jede Lebend- und Totgeburt innerhalb einer Woche der zuständigen Personenstandsbehörde anzuzeigen.
  Fehlgeburten sind nicht anzuzeigen.“
* **§ 9 Abs 2 HebG:** „Freiberuflich tätige Hebammen haben die Dokumentation mindestens zehn Jahre aufzubewahren.“
* **§ 22a Abs 2 HebG:** „Die Untersagung kann um bis zu weitere sechs Wochen, längstens bis zum Abschluss des Verfahrens betreffend die
  Entziehung der Berufsberechtigung (§ 22), verlängert werden.“
* **§ 37 Abs 1 HebG:** „Der Besuch eines Fortbildungskurses ist weiters nach einer mehr als zweijährigen Berufsunterbrechung
  verpflichtend.“
* **§ 42d Abs 1 Z 2 HebG:** „zeitweiliger Verzicht auf die Berechtigung zur Ausübung des Hebammenberufs in der Dauer von mehr als drei
  Jahren;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Modelliert ist die gelesene Fassung. `anzeigeRechtzeitig`, `aufbewahrungspflicht`, `untersagungHoechstens`, `fortbildungErfuellt` und
`kursNachUnterbrechung` geben für frühere Tage `none`. Die übrigen Regeln sind ohne Datum formuliert; die Antwort für einen
bestimmten Tag geben die Funktionen mit der Endung `Am`, die vor dem Beginn der gelesenen Fassung `none` liefern (§§ 22 und 42d:
vorsichtig ab dem 18. Jänner 2016 bzw. 1. Jänner 2014). Die Tage stehen im RIS bei den Dokumenten; § 62a
nennt die Novellen dazu: § 9 Abs 1 und 2 seit 25. Oktober 2013 (§ 62a Abs 6 Z 3), § 8 Abs 1 seit 1. November 2013 (Z 1), § 37 in der
Fassung ohne Abs 2 und 3 seit 27. September 2013 (Z 4, RIS ‚ab 2013-09-27‘), § 6a seit 30. Oktober 2019 (RIS), § 22 seit 18. Jänner
2016, § 22a seit 1. Juli 2018 (§ 62a Abs 12). Die früheren Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 beim OGH (Justiz) und beim VwGH zu den §§ 6a, 9, 22, 22a und 37 HebG (‚HebG 1994 §…‘), siehe den
Prüfbericht, dazu beim LVwG zu den §§ 22 und 22a und beim VwGH zu § 10. Zur Vertrauenswürdigkeit (§ 10 Z 2), von der die Entziehung nach
§ 22 abhängt und die im Modell eine Wertung ist:

* **VwGH Ro 2016/11/0020, 16. 11. 2017** (ECLI:AT:VWGH:2017:RO2016110020.J03): »nicht nur strafgerichtliche Verurteilungen, sondern auch Berufspflichtverletzungen Vertrauensunwürdigkeit begründen können«.
* **LVwG Kärnten KLVwG-1025/11/2024, 15. 10. 2024** (ECLI:AT:LVWGKA:2024:KLVwG.1025.11.2024): Die neuerliche Eintragung nach § 22 Abs 3 wurde
  versagt, weil auf eine schwere, lange zurückliegende Verfehlung weitere Übertretungen folgten; § 22 Abs 3 ist nicht modelliert.

## Befunde

* Die Ausnahme von der Anzeigepflicht wegen des Vertrauensverhältnisses (§ 6a Abs 3 Z 2) gilt nicht bei unmittelbarer Gefahr
  (`anzeigepflicht_bei_gefahr`). Für Unterschiebung und Aussetzung (Abs 2) nennt das Gesetz keine Ausnahme: Abs 3 nennt nur
  „eine Pflicht zur Anzeige nach Abs. 1“ (Lesart aus dem Wortlaut; `anzeigeUnterschiebung`).
* § 9 Abs 2 sagt nicht, wann die zehn Jahre beginnen; der Beginn ist eine Eingabe. Über die zehn Jahre hinaus sagt der Satz nichts
  (‚mindestens‘): das Modell antwortet dort `none`, nicht ‚darf vernichten‘.

## Nicht modelliert

* § 3, § 4 (Beiziehung, Grenzen der eigenverantwortlichen Ausübung), § 6 Abs 1 bis 4 und 6, § 7 (Verschwiegenheit), § 9 Abs 1 und
  § 9a (Inhalt der Dokumentation, Aufklärung).
* § 8 Abs 2 und 3 (Datenkatalog, Porto).
* § 17, § 19, § 21 (Fortbildungsbewilligung, Berufssitz, vorübergehende Ausübung), § 22 Abs 2 bis 4 (Streichung, Verständigung).
* § 22a Abs 3 bis 7 (Verständigungen, Rechtsmittel); die Dauer der Untersagung nach Abs 1 (bis zum rechtskräftigen Abschluss des
  Verfahrens). Die Z 1 und 2 des Abs 2 sind in einer Wertung zusammengefasst.
* @nicht-modelliert 10010804/p9/abs2/satz2: Einsicht in die Dokumentation und Kopien gegen Kostenersatz.
* Die Strafen des § 54a Abs 1 Z 4 für Verstöße gegen diese Pflichten: nicht Gegenstand dieses Moduls.

* @nicht-modelliert 10010804/p5/abs5: Bezug der Arzneimittel in Apotheken persönlich; Vorgang ohne Voraussetzung über Abs 1 bis 4 hinaus.
* @nicht-modelliert 10010804/p5/abs6: Pflicht, die Arzneimittel vorrätig zu halten: ohne Menge, Frist oder Ausnahme.
* @nicht-modelliert 10010804/p5/abs7: Die Gebarung ist in der Dokumentation festzuhalten: Inhalt der Dokumentation.
* @nicht-modelliert 10010804/p8/abs2: Verweis auf § 9 PStG 2013 und Datenkatalog.
* @nicht-modelliert 10010804/p8/abs3: Portobefreiung und Vergütung der Beförderung.
* @nicht-modelliert 10010804/p9/abs1: Inhalt der Dokumentation und Auskunftsberechtigte; ohne Zahl oder Frist.
* @nicht-modelliert 10010804/p22/abs2: Vollzug der Entziehung (Streichung, Ausweis, Verständigung).
* @nicht-modelliert 10010804/p22/abs3: Neuerliche Anmeldung, sobald die Erfordernisse nachgewiesen werden; keine Frist.
* @nicht-modelliert 10010804/p22/abs4: Meldung an EWR-Behörden.
* @nicht-modelliert 10010804/p22a/abs3: Verständigungen von Gericht und Staatsanwaltschaft.
* @nicht-modelliert 10010804/p22a/abs4: Verständigungspflichten der Gerichte.
* @nicht-modelliert 10010804/p22a/abs5: Anhörung vor der Untersagung: Verfahren.
* @nicht-modelliert 10010804/p22a/abs6: Beschwerde ohne aufschiebende Wirkung: Rechtsmittel.
* @nicht-modelliert 10010804/p22a/abs7: Meldung an EWR-Behörden.
* @nicht-modelliert 10010804/p37/abs1/satz3: redaktionelle Anmerkung.
* @nicht-modelliert 10010804/p37/abs4: Organisation der Kurse durch das Gremium.
* @nicht-modelliert 10010804/p37/abs5: Bestätigung im Fortbildungspass.
* @nicht-modelliert 10010804/p37/abs6: Anrechnung durch das Gremium (Ermessen); die Kurstage sind Eingabe.
* @nicht-modelliert 10010804/p37/abs7: Verordnungsermächtigung.
* @nicht-modelliert 10010804/p42d/abs2: Wirksamkeit des Verzichts frühestens mit Einlangen; das Modell nimmt den Beginn des Verzichts als Eingabe.

## Annahmen

‚Zehn Jahre‘, ‚sechs Wochen‘ und ‚zwei Jahre‘ rechnen ab dem Tag der Eingabe mit `Datum.plusJahre` bzw. `plusTage`, der
entsprechende Tag zählt noch zur Frist (*Lesart*). Beim zeitweiligen Verzicht (§ 42d) ist `bis` das Ende der Dauer: genau drei
Jahre danach ist noch nicht ‚mehr‘. Daten sind gültige Kalendertage.
-/

-- Modultabelle: §§ 5, 6a, 8, 9, 22, 22a, 37, 42d HebG | `anzeigepflicht_bei_gefahr`, `untersagung_hoechstens_zwoelf_wochen`, `meldepflicht_ab_500_gramm`

namespace AustrianLawLean.HebG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 5: Arzneimittel ohne ärztliche Anordnung -/

/-- Die vier Fälle des § 5 Abs 1 bis 4. -/
inductive Arzneimittelfall where
  /-- Abs 1: krampflösend oder schmerzstillend in der Eröffnungsperiode. -/
  | schmerzstillend (eroeffnungsperiode suchtgift : Bool) (angezeigt indikation : Wertung)
  /-- Abs 2: Wehenmittel oder wehenhemmende Mittel. -/
  | wehenmittel (gefahrImVerzug arztRechtzeitig einweisungRechtzeitig : Wertung)
  /-- Abs 3: intramuskulär zur Rhesus-Prophylaxe. -/
  | rhesus (intramuskulaer aerztlichFestgestellt : Bool)
  /-- Abs 4: prophylaktisch unmittelbar nach der Geburt. -/
  | prophylaxe (unmittelbarNachGeburt vonGesundheitsbehoerdenEmpfohlen : Bool)

/-- § 5 Abs 1 bis 4: ob die Anwendung ohne ärztliche Anordnung nach diesen Absätzen erlaubt ist. `nein` heißt: nicht nach § 5,
nichts über andere Grundlagen (etwa eine ärztliche Anordnung).
@key 10010804/p5/abs1
@key 10010804/p5/abs2
@key 10010804/p5/abs3
@key 10010804/p5/abs4 -/
def ohneAnordnung : Arzneimittelfall → Wertung
  | .schmerzstillend e s a i => (Wertung.ofBool (e && !s)).und (a.und i)
  | .wehenmittel g arzt ein => g.und (arzt.nicht.oder ein.nicht)
  | .rhesus i f => Wertung.ofBool (i && f)
  | .prophylaxe u emp => Wertung.ofBool (u && emp)

/-- Ein Suchtgift darf nach Abs 1 nie ohne Anordnung angewendet werden, auch bei offener Indikation. -/
theorem suchtgift_nie (e : Bool) (a i : Wertung) : ohneAnordnung (.schmerzstillend e true a i) = .nein := by
  cases e <;> cases a <;> cases i <;> rfl

/-- Abs 2 Z 1 oder Z 2: Ist der Arzt nicht rechtzeitig erreichbar, kommt es auf die Einweisung nicht an (bei Gefahr im Verzug). -/
theorem arzt_nicht_erreichbar_genuegt (ein : Wertung) : ohneAnordnung (.wehenmittel .ja .nein ein) = .ja := by
  cases ein <;> rfl

/-- Ohne Gefahr im Verzug nie, auch wenn weder Arzt noch Einweisung erreichbar sind. -/
theorem ohne_gefahr_nie (arzt ein : Wertung) : ohneAnordnung (.wehenmittel .nein arzt ein) = .nein := by
  cases arzt <;> cases ein <;> rfl

example : ohneAnordnung (.schmerzstillend true false .ja .ja) = .ja := by decide
example : ohneAnordnung (.wehenmittel .ja .ja .ja) = .nein := by decide
example : ohneAnordnung (.rhesus true false) = .nein := by decide
example : ohneAnordnung (.prophylaxe true true) = .ja := by decide

/-! ## § 6a: Anzeigepflicht -/

/-- Worauf sich der Verdacht nach § 6a Abs 1 richtet (Z 1 bis 3). -/
inductive Verdachtsfall where
  /-- Z 1: Tod, schwere Körperverletzung oder Vergewaltigung. -/
  | todOderSchwereVerletzung
  /-- Z 2: Kinder oder Jugendliche misshandelt, gequält, vernachlässigt oder sexuell missbraucht. -/
  | kinder
  /-- Z 3: wehrlose Volljährige. -/
  | wehrlose
  deriving DecidableEq, Repr

/-- Sachverhalt für die Anzeigepflicht. Die Felder sind für HebG, MTD-Gesetz und PThG gleich; `volljaehrig` und
`entscheidungsfaehig` meinen die Person, deren Wille nach der jeweiligen Z 1 zählt. -/
structure Anzeigelage where
  /-- ‚in Ausübung der beruflichen Tätigkeit‘: Der Verdacht hat sich bei der Berufsausübung ergeben (§ 6a Abs 1 HebG, § 37 Abs 1
  MTD-Gesetz, § 45 Abs 5 PThG). -/
  inBerufsausuebung : Wertung
  /-- ‚der begründete Verdacht‘, dass eine gerichtlich strafbare Handlung vorliegt. -/
  begruendet : Wertung
  /-- Worauf sich der Verdacht richtet. -/
  fall : Verdachtsfall
  /-- Bei `fall = kinder`: Der Verdacht betrifft zugleich Tod, schwere Körperverletzung oder Vergewaltigung (Z 1). -/
  zugleichZ1 : Bool
  /-- Die betreute Person ist volljährig. -/
  volljaehrig : Bool
  /-- Sie ist handlungs- oder entscheidungsfähig. -/
  entscheidungsfaehig : Bool
  /-- Die Anzeige würde ihrem ausdrücklichen Willen widersprechen. -/
  widerspricht : Bool
  /-- ‚unmittelbare Gefahr‘ für diese oder eine andere Person. -/
  gefahr : Wertung
  /-- Die Anzeige würde die Tätigkeit beeinträchtigen, deren Wirksamkeit ein Vertrauensverhältnis braucht. -/
  vertrauenBeeintraechtigt : Wertung
  /-- Im Dienstverhältnis: Meldung an den Dienstgeber erstattet und durch diesen Anzeige erfolgt. -/
  dienstgeberHatAngezeigt : Bool
  /-- Der Verdacht richtet sich gegen Angehörige (§ 72 StGB). -/
  gegenAngehoerige : Bool
  /-- Das Wohl des Kindes oder Jugendlichen erfordert das Unterbleiben. -/
  wohlErfordert : Wertung
  /-- Mitteilung an den Kinder- und Jugendhilfeträger erfolgt, gegebenenfalls Kinderschutzeinrichtung einbezogen. -/
  mitteilungErfolgt : Bool

/-- § 6a Abs 4: die Anzeige kann in Fällen der Z 2 unterbleiben. Ist zugleich Z 1 erfüllt, sagt der Wortlaut nicht, ob das auch die
Pflicht wegen Z 1 erfasst (*Lesart*): `offen`.
@key 10010804/p6a/abs4 -/
def darfUnterbleiben (l : Anzeigelage) : Wertung :=
  (Wertung.ofBool (decide (l.fall = .kinder) && l.gegenAngehoerige && l.mitteilungErfolgt)).und
    (l.wohlErfordert.und (if l.zugleichZ1 then .offen else .ja))

/-- § 6a Abs 1, 3 und 4: die Pflicht zur Anzeige. `ja`: Anzeigepflicht; `nein`: keine Pflicht nach § 6a Abs 1 (kein Verbot der Anzeige).
Hat sich der Verdacht nicht in Ausübung der beruflichen Tätigkeit ergeben, verpflichtet diese Bestimmung nicht.
@key 10010804/p6a/abs1
@key 10010804/p6a/abs3 -/
def anzeigepflicht (l : Anzeigelage) : Wertung :=
  let z1 := (Wertung.ofBool (l.volljaehrig && l.entscheidungsfaehig && l.widerspricht)).und l.gefahr.nicht
  let z2 := l.vertrauenBeeintraechtigt.und l.gefahr.nicht
  let z3 := Wertung.ofBool l.dienstgeberHatAngezeigt
  (l.inBerufsausuebung.und l.begruendet).und ((z1.oder (z2.oder z3)).oder (darfUnterbleiben l)).nicht

/-- § 6a Abs 2: Unterschiebung eines Kindes oder Aussetzung; unverzügliche Anzeige an die Sicherheitsbehörde. Die Ausnahmen des
Abs 3 nennen nur Abs 1. Anders als Abs 1 verlangt Abs 2 keinen Verdacht ‚in Ausübung der beruflichen Tätigkeit‘ (er lautet ‚wenn
sich ihnen begründeter Verdacht … ergibt‘); aus der Lage liest die Funktion deshalb nur den begründeten Verdacht.
@key 10010804/p6a/abs2 -/
def anzeigeUnterschiebung (l : Anzeigelage) : Wertung := l.begruendet

/-- Bei unmittelbarer Gefahr hebt weder der Wille noch das Vertrauensverhältnis die Pflicht auf; nur Z 3 und Abs 4 bleiben. -/
theorem anzeigepflicht_bei_gefahr (l : Anzeigelage) (hg : l.gefahr = .ja) (hb : l.begruendet = .ja) (ha : l.inBerufsausuebung = .ja)
    (hd : l.dienstgeberHatAngezeigt = false) (hu : darfUnterbleiben l = .nein) : anzeigepflicht l = .ja := by
  cases hv : l.vertrauenBeeintraechtigt <;> cases hw : (l.volljaehrig && l.entscheidungsfaehig && l.widerspricht) <;>
    simp [anzeigepflicht, ha, hg, hb, hd, hu, hv, hw, Wertung.und, Wertung.oder, Wertung.nicht, Wertung.ofBool]

/-- Wille, Gefahr und Dienstgebermeldung ändern an der Anzeige nach Abs 2 nichts (ausgewiesen: Entfaltung der Definition). -/
theorem unterschiebung_ignoriert_ausnahmen (l : Anzeigelage) (w d : Bool) (g : Wertung) :
    anzeigeUnterschiebung { l with widerspricht := w, dienstgeberHatAngezeigt := d, gefahr := g } = anzeigeUnterschiebung l := rfl

/-- Beispiel: Wille der volljährigen entscheidungsfähigen Frau, keine Gefahr: keine Pflicht. -/
def beispielWille : Anzeigelage :=
  { inBerufsausuebung := .ja, begruendet := .ja, fall := .todOderSchwereVerletzung, zugleichZ1 := false, volljaehrig := true, entscheidungsfaehig := true,
    widerspricht := true, gefahr := .nein, vertrauenBeeintraechtigt := .nein, dienstgeberHatAngezeigt := false,
    gegenAngehoerige := false, wohlErfordert := .nein, mitteilungErfolgt := false }

example : anzeigepflicht beispielWille = .nein := by decide
/-- Jede der Ausnahmen des Abs 3 genügt für sich. -/
example : anzeigepflicht { beispielWille with widerspricht := false, vertrauenBeeintraechtigt := .ja } = .nein ∧
    anzeigepflicht { beispielWille with widerspricht := false, dienstgeberHatAngezeigt := true } = .nein := by decide
/-- Privat erfahren: keine Pflicht nach Abs 1, auch bei unmittelbarer Gefahr; offen, wenn die Einordnung offen ist. -/
example : anzeigepflicht { beispielWille with inBerufsausuebung := .nein, gefahr := .ja } = .nein := by decide
example : anzeigepflicht { beispielWille with inBerufsausuebung := .offen, gefahr := .ja } = .offen := by decide
example : anzeigeUnterschiebung { beispielWille with inBerufsausuebung := .nein } = .ja := by decide
example : anzeigepflicht { beispielWille with volljaehrig := false } = .ja := by decide
example : anzeigepflicht { beispielWille with gefahr := .ja } = .ja := by decide
example : anzeigepflicht { beispielWille with gefahr := .offen } = .offen := by decide
example : anzeigepflicht { beispielWille with widerspricht := false, begruendet := .nein } = .nein := by decide
example : anzeigepflicht
    { beispielWille with fall := .kinder, widerspricht := false, gegenAngehoerige := true, wohlErfordert := .ja, mitteilungErfolgt := true } = .nein := by decide
/-- Verdacht zugleich nach Z 1: ob die Anzeige dennoch unterbleiben darf, ist offen. -/
example : anzeigepflicht
    { beispielWille with fall := .kinder, zugleichZ1 := true, widerspricht := false, gegenAngehoerige := true, wohlErfordert := .ja, mitteilungErfolgt := true } = .offen := by decide
/-- Abs 4 nur in Fällen der Z 2: bei Wehrlosen bleibt die Pflicht. -/
example : anzeigepflicht
    { beispielWille with fall := .wehrlose, widerspricht := false, gegenAngehoerige := true, wohlErfordert := .ja, mitteilungErfolgt := true } = .ja := by decide

/-! ## § 8: Geburtsanzeige -/

/-- § 8 Abs 1 Z 1 bis 3: die drei Geburtsfälle. -/
inductive Geburtsfall where
  | lebendgeburt
  | totgeburt
  | fehlgeburt
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Z 1 bis 3: Lebenszeichen (Atmung, Herzschlag u. a.) entscheiden zuerst, dann das Geburtsgewicht (mindestens 500 Gramm). -/
def geburtsfall (lebenszeichen : Bool) (gewichtGramm : Nat) : Geburtsfall :=
  if lebenszeichen then .lebendgeburt else if 500 ≤ gewichtGramm then .totgeburt else .fehlgeburt

/-- § 8 Abs 1 Satz 1 und 2: anzuzeigen sind Lebend- und Totgeburten, nicht Fehlgeburten.
@key 10010804/p8/abs1 -/
def meldepflichtig (g : Geburtsfall) : Bool := g != .fehlgeburt

/-- § 8 Abs 1: Anzeige ‚innerhalb einer Woche‘. Ob ein Ende an einem freien Tag auf den nächsten Werktag rückt, lässt das Modell
offen (*Lesart*). `none`: Geburt vor dem 1. November 2013 (frühere Fassung). -/
def anzeigeRechtzeitig (geburt anzeige : Datum) : Option Wertung :=
  if Datum.lt geburt ⟨2013, 11, 1⟩ then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (geburt.plusTage 7) anzeige)

/-- Bei Geburten ohne Lebenszeichen entscheidet genau die Grenze von 500 Gramm. -/
theorem meldepflicht_ab_500_gramm (g : Nat) : meldepflichtig (geburtsfall false g) = decide (500 ≤ g) := by
  by_cases h : 500 ≤ g <;> simp [geburtsfall, meldepflichtig, h]

/-- Eine Lebendgeburt ist bei jedem Gewicht anzuzeigen. -/
theorem lebendgeburt_immer_meldepflichtig (g : Nat) : meldepflichtig (geburtsfall true g) = true := rfl

example : geburtsfall false 500 = .totgeburt := by decide
example : geburtsfall false 499 = .fehlgeburt := by decide
example : anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .ja := by decide +kernel
example : anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = some .nein := by decide +kernel
/-- Ende am Samstag (7. März 2026): bis Montag offen. -/
example : anzeigeRechtzeitig ⟨2026, 2, 28⟩ ⟨2026, 3, 9⟩ = some .offen := by decide +kernel
example : anzeigeRechtzeitig ⟨2013, 10, 31⟩ ⟨2013, 11, 1⟩ = none := by decide +kernel

/-! ## § 9 Abs 2: Aufbewahrung -/

/-- § 9 Abs 2 Satz 1: Muss die freiberuflich tätige Hebamme die Dokumentation am Tag `tag` noch aufbewahren? `fristbeginn` ist der Tag,
ab dem die zehn Jahre laufen; das Gesetz nennt ihn nicht (Eingabe). `none`: nicht freiberuflich, Beginn vor dem 25. Oktober 2013 oder
Tag nach den zehn Jahren (‚mindestens‘).
@key 10010804/p9/abs2/satz1 -/
def aufbewahrungspflicht (freiberuflich : Bool) (fristbeginn tag : Datum) : Option Bool :=
  if freiberuflich = false || Datum.lt fristbeginn ⟨2013, 10, 25⟩ then none
  else if Datum.le tag (fristbeginn.plusJahre 10) then some true
  else none

/-- Das Modell sagt nie ‚darf vernichtet werden‘ (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem aufbewahrung_nie_nein (f : Bool) (b t : Datum) : aufbewahrungspflicht f b t ≠ some false := by
  unfold aufbewahrungspflicht; split
  · simp
  · split <;> simp

example : aufbewahrungspflicht true ⟨2016, 5, 4⟩ ⟨2026, 5, 4⟩ = some true := by decide +kernel
example : aufbewahrungspflicht true ⟨2016, 5, 4⟩ ⟨2026, 5, 5⟩ = none := by decide +kernel
example : aufbewahrungspflicht false ⟨2016, 5, 4⟩ ⟨2020, 5, 4⟩ = none := by decide +kernel
example : aufbewahrungspflicht true ⟨2013, 10, 24⟩ ⟨2020, 5, 4⟩ = none := by decide +kernel

/-! ## § 22 und § 22a: Entziehung und vorläufige Untersagung -/

/-- Die Voraussetzungen des § 10 Z 1 bis 5, je als Wertung, bestehen sie (noch) und bestanden sie ursprünglich? -/
structure Voraussetzungen where
  handlungsfaehig : Wertung
  eignungUndVertrauen : Wertung
  qualifikation : Wertung
  sprache : Wertung
  imRegister : Wertung

/-- § 22 Abs 1: Entziehung, wenn eine Voraussetzung des § 10 Z 1 bis 5 weggefallen ist oder ursprünglich nicht bestand.
`ja` = zu entziehen. Das Gesetz sieht hier keine gelinderen Maßnahmen vor.
@key 10010804/p22/abs1 -/
def zuEntziehen (v : Voraussetzungen) : Wertung :=
  (v.handlungsfaehig.und (v.eignungUndVertrauen.und (v.qualifikation.und (v.sprache.und v.imRegister)))).nicht

/-- Fehlt auch nur die Sprachkenntnis, ist zu entziehen, gleich was sonst offen ist. -/
theorem sprache_fehlt_entzieht (v : Voraussetzungen) (h : v.sprache = .nein) : zuEntziehen v = .ja := by
  cases v with
  | mk a b c d e =>
    simp only at h; subst h
    cases a <;> cases b <;> cases c <;> cases e <;> rfl

example : zuEntziehen ⟨.ja, .ja, .ja, .ja, .ja⟩ = .nein := by decide
example : zuEntziehen ⟨.ja, .offen, .ja, .ja, .ja⟩ = .offen := by decide

/-- § 22a Abs 2 Z 1 und 2: Untersagung nur bei Unfähigkeit wegen psychischer Krankheit oder Missbrauchs und Gefahr in Verzug.
@key 10010804/p22a/abs2/satz1 -/
def untersagungAbs2 (unfaehigAusDiesenGruenden gefahrImVerzug : Wertung) : Wertung :=
  unfaehigAusDiesenGruenden.und gefahrImVerzug

/-- § 22a Abs 1: gerichtliche (einstweilige) Erwachsenenvertretung oder Strafverfahren wegen grober Verfehlungen, dazu öffentliches
Wohl und Gefahr in Verzug.
@key 10010804/p22a/abs1 -/
def untersagungAbs1 (erwachsenenvertretung : Bool) (strafverfahrenGrob wohlErfordert gefahrImVerzug : Wertung) : Wertung :=
  ((Wertung.ofBool erwachsenenvertretung).oder strafverfahrenGrob).und (wohlErfordert.und gefahrImVerzug)

/-- § 22a Abs 2 Satz 2 und 3: der späteste letzte Tag der Untersagung nach Abs 2. Erst sechs Wochen (42 Tage); verlängert höchstens um
weitere sechs Wochen und höchstens bis zum Abschluss des Entziehungsverfahrens. Die Deckelung mit dem Verfahrensende gilt nach dem
Satzbau nur für die Verlängerung (*Lesart*). `none`: Beginn vor dem 1. Juli 2018.
@key 10010804/p22a/abs2 -/
def untersagungHoechstens (beginn : Datum) (verlaengert : Bool) (verfahrensende : Option Datum) : Option Datum :=
  if Datum.lt beginn ⟨2018, 7, 1⟩ then none
  else
    let erst := beginn.plusTage 42
    if verlaengert = false then some erst
    else
      let weit := beginn.plusTage 84
      some (match verfahrensende with
        | none => weit
        | some v => if Datum.lt v erst then erst else if Datum.lt v weit then v else weit)

/-- Länger als zwölf Wochen (84 Tage ab Beginn) ist die Untersagung nach Abs 2 nie: das Ergebnis ist der 42. oder der 84. Tag oder
liegt vor dem 84. -/
theorem untersagung_hoechstens_zwoelf_wochen (b e : Datum) (verl : Bool) (v : Option Datum)
    (h : untersagungHoechstens b verl v = some e) :
    e = b.plusTage 42 ∨ e = b.plusTage 84 ∨ Datum.lt e (b.plusTage 84) = true := by
  unfold untersagungHoechstens at h
  split at h
  · simp at h
  · dsimp only at h
    split at h
    · exact Or.inl (Option.some.inj h).symm
    · cases v with
      | none => exact Or.inr (Or.inl (Option.some.inj h).symm)
      | some v =>
        dsimp only at h
        split at h
        · exact Or.inl (Option.some.inj h).symm
        · split at h
          · rename_i hv
            exact Or.inr (Or.inr ((Option.some.inj h) ▸ hv))
          · exact Or.inr (Or.inl (Option.some.inj h).symm)

/-- Beispiel: Beginn 2. März 2026, spätestens 25. Mai 2026, mit und ohne späteres Verfahrensende. -/
example : untersagungHoechstens ⟨2026, 3, 2⟩ true none = some ⟨2026, 5, 25⟩ ∧
    untersagungHoechstens ⟨2026, 3, 2⟩ true (some ⟨2027, 1, 1⟩) = some ⟨2026, 5, 25⟩ := by decide +kernel

/-- Das Verfahrensende kürzt die Verlängerung, aber nicht die ersten sechs Wochen. -/
example : untersagungHoechstens ⟨2026, 3, 2⟩ true (some ⟨2026, 3, 20⟩) = some ⟨2026, 4, 13⟩ := by decide +kernel
example : untersagungHoechstens ⟨2026, 3, 2⟩ true (some ⟨2026, 5, 1⟩) = some ⟨2026, 5, 1⟩ := by decide +kernel
example : untersagungHoechstens ⟨2026, 3, 2⟩ false none = some ⟨2026, 4, 13⟩ := by decide +kernel
example : untersagungHoechstens ⟨2018, 6, 30⟩ false none = none := by decide +kernel
example : untersagungAbs1 true .nein .ja .ja = .ja := by decide
example : untersagungAbs1 false .nein .ja .ja = .nein := by decide
example : untersagungAbs1 false .offen .ja .ja = .offen := by decide
example : untersagungAbs2 .ja .nein = .nein := by decide

/-! ## § 37 Abs 1: Fortbildung -/

/-- § 37 Abs 1 Satz 1: fünf Tage Fortbildungskurse in Abständen von fünf Jahren. `none`: Zeitraum vor dem 27. September 2013.
@key 10010804/p37/abs1/satz1 -/
def fortbildungErfuellt (fensterBeginn : Datum) (kurstage : Nat) : Option Bool :=
  if Datum.lt fensterBeginn ⟨2013, 9, 27⟩ then none else some (decide (5 ≤ kurstage))

/-- § 37 Abs 1 Satz 2: Kurs nach einer mehr als zweijährigen Berufsunterbrechung. Genau zwei Jahre sind nicht ‚mehr‘.
@key 10010804/p37/abs1/satz2 -/
def kursNachUnterbrechung (beginn wiederaufnahme : Datum) : Option Bool :=
  if Datum.lt wiederaufnahme ⟨2013, 9, 27⟩ then none
  else some (Datum.lt (beginn.plusJahre 2) wiederaufnahme)

example : fortbildungErfuellt ⟨2020, 1, 1⟩ 5 = some true := by decide +kernel
example : fortbildungErfuellt ⟨2020, 1, 1⟩ 4 = some false := by decide +kernel
example : fortbildungErfuellt ⟨2013, 9, 26⟩ 9 = none := by decide +kernel
example : kursNachUnterbrechung ⟨2022, 4, 1⟩ ⟨2024, 4, 1⟩ = some false := by decide +kernel
example : kursNachUnterbrechung ⟨2022, 4, 1⟩ ⟨2024, 4, 2⟩ = some true := by decide +kernel

/-! ## § 42d: Streichung aus dem Register -/

/-- § 42d Abs 1: Anlässe der Streichung. -/
inductive Anlass where
  | dauernderVerzicht
  /-- Zeitweiliger Verzicht mit Beginn und Ende. -/
  | zeitweiligerVerzicht (von_ bis : Datum)
  | entziehung
  | tod

/-- § 42d Abs 1 Z 1 bis 4; zeitweiliger Verzicht nur bei einer Dauer von ‚mehr als drei Jahren‘. `none`: das Ende liegt vor dem
Beginn (unmögliche Eingabe).
@key 10010804/p42d/abs1 -/
def zuStreichen : Anlass → Option Bool
  | .dauernderVerzicht => some true
  | .zeitweiligerVerzicht v b => if Datum.lt b v then none else some (Datum.lt (v.plusJahre 3) b)
  | .entziehung => some true
  | .tod => some true

example : zuStreichen (.zeitweiligerVerzicht ⟨2022, 1, 1⟩ ⟨2025, 1, 1⟩) = some false := by decide +kernel
example : zuStreichen (.zeitweiligerVerzicht ⟨2022, 1, 1⟩ ⟨2025, 1, 2⟩) = some true := by decide +kernel
example : zuStreichen (.zeitweiligerVerzicht ⟨2025, 1, 2⟩ ⟨2022, 1, 1⟩) = none := by decide +kernel
example : zuStreichen .dauernderVerzicht = some true := by decide
example : zuStreichen .entziehung = some true ∧ zuStreichen .tod = some true := by decide
/-- Ende am Tag des Beginns: möglich, aber keine drei Jahre. -/
example : zuStreichen (.zeitweiligerVerzicht ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩) = some false := by decide +kernel

/-! ## Antworten für einen Stichtag -/

/-- `x` gilt nur, wenn der Stichtag nicht vor `beginn` liegt; davor weiß das Modell nichts (`none`). -/
def abStichtag {α : Type} (beginn stichtag : Datum) (x : α) : Option α :=
  if Datum.lt stichtag beginn then none else some x

/-- § 5 Abs 1 bis 4 am Tag der Anwendung; § 5 Abs 2 in dieser Fassung seit 27. September 2013. -/
def ohneAnordnungAm (stichtag : Datum) (f : Arzneimittelfall) : Option Wertung :=
  abStichtag ⟨2013, 9, 27⟩ stichtag (ohneAnordnung f)

/-- § 6a Abs 1, 3 und 4 am Tag des Verdachts; seit 30. Oktober 2019. -/
def anzeigepflichtAm (stichtag : Datum) (l : Anzeigelage) : Option Wertung :=
  abStichtag ⟨2019, 10, 30⟩ stichtag (anzeigepflicht l)

/-- § 6a Abs 2 am Tag des Verdachts; seit 30. Oktober 2019. -/
def anzeigeUnterschiebungAm (stichtag : Datum) (l : Anzeigelage) : Option Wertung :=
  abStichtag ⟨2019, 10, 30⟩ stichtag (anzeigeUnterschiebung l)

/-- § 8 Abs 1: Anzeigepflicht für eine Geburt am Tag `stichtag`; seit 1. November 2013. -/
def meldepflichtigAm (stichtag : Datum) (g : Geburtsfall) : Option Bool :=
  abStichtag ⟨2013, 11, 1⟩ stichtag (meldepflichtig g)

/-- § 22 Abs 1 am Tag der Entscheidung. -/
def zuEntziehenAm (stichtag : Datum) (v : Voraussetzungen) : Option Wertung :=
  abStichtag ⟨2016, 1, 18⟩ stichtag (zuEntziehen v)

/-- § 22a Abs 1 am Tag der Untersagung; seit 1. Juli 2018. -/
def untersagungAbs1Am (stichtag : Datum) (erwachsenenvertretung : Bool) (strafverfahrenGrob wohlErfordert gefahrImVerzug : Wertung) :
    Option Wertung :=
  abStichtag ⟨2018, 7, 1⟩ stichtag (untersagungAbs1 erwachsenenvertretung strafverfahrenGrob wohlErfordert gefahrImVerzug)

/-- § 22a Abs 2 Satz 1 am Tag der Untersagung; seit 1. Juli 2018. -/
def untersagungAbs2Am (stichtag : Datum) (unfaehig gefahrImVerzug : Wertung) : Option Wertung :=
  abStichtag ⟨2018, 7, 1⟩ stichtag (untersagungAbs2 unfaehig gefahrImVerzug)

example : untersagungAbs1Am ⟨2018, 6, 30⟩ true .nein .ja .ja = none := by decide +kernel
example : untersagungAbs2Am ⟨2018, 7, 1⟩ .ja .ja = some .ja := by decide +kernel

/-- § 42d Abs 1 am Tag der Streichung. -/
def zuStreichenAm (stichtag : Datum) (a : Anlass) : Option Bool :=
  (abStichtag ⟨2014, 1, 1⟩ stichtag (zuStreichen a)).join

example : anzeigepflichtAm ⟨2019, 10, 29⟩ beispielWille = none := by decide +kernel
example : anzeigepflichtAm ⟨2019, 10, 30⟩ beispielWille = some .nein := by decide +kernel
example : ohneAnordnungAm ⟨2013, 9, 26⟩ (.prophylaxe true true) = none := by decide +kernel
example : anzeigeUnterschiebungAm ⟨2019, 10, 29⟩ beispielWille = none := by decide +kernel
example : meldepflichtigAm ⟨2013, 10, 31⟩ .totgeburt = none := by decide +kernel
example : zuEntziehenAm ⟨2016, 1, 17⟩ ⟨.ja, .ja, .ja, .ja, .ja⟩ = none := by decide +kernel
example : zuStreichenAm ⟨2013, 12, 31⟩ .entziehung = none := by decide +kernel
example : zuStreichenAm ⟨2014, 1, 1⟩ .entziehung = some true := by decide +kernel

end AustrianLawLean.HebG.Pflichten
