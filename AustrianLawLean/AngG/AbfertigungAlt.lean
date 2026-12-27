import AustrianLawLean.BMSVG.Abfertigung

/-!
# Abfertigung alt für Angestellte (§§ 23, 23a AngG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Angestelltengesetz (AngG, Gesetzesnummer `10008069`) Art. 1 § 23
(`NOR40052739`), Art. 1 § 23a (`NOR40210630`). Gilt für Dienstverhältnisse mit vereinbartem Beginn vor
dem 1. Jänner 2003 (`BMSVG.Abfertigung.systemFuer`); danach gilt die Abfertigung neu.

Zitate:
* **§ 23 Abs 1 Satz 1 und 2 AngG:** „Hat das Dienstverhältnis ununterbrochen drei Jahre gedauert, so
  gebührt dem Angestellten bei Auflösung des Dienstverhältnisses eine Abfertigung. Diese beträgt das
  Zweifache des dem Angestellten für den letzten Monat des Dienstverhältnisses gebührenden Entgeltes
  und erhöht sich nach fünf Dienstjahren auf das Dreifache, nach zehn Dienstjahren auf das
  Vierfache, nach fünfzehn Dienstjahren auf das Sechsfache, nach zwanzig Dienstjahren auf das
  Neunfache und nach fünfundzwanzig Dienstjahren auf das Zwölffache des monatlichen Entgeltes.“
* **§ 23 Abs 1 Satz 3 und 4 AngG:** „Alle Zeiten, die der Angestellte in unmittelbar vorausgegangenen
  Dienstverhältnissen als Arbeiter oder Lehrling zum selben Dienstgeber zurückgelegt hat, sind für
  die Abfertigung zu berücksichtigen; Zeiten eines Lehrverhältnisses jedoch nur dann, wenn das
  Dienstverhältnis einschließlich der Lehrzeit mindestens sieben Jahre ununterbrochen gedauert hat.
  Zeiten eines Lehrverhältnisses allein begründen keinen Abfertigungsanspruch.“
* **§ 23 Abs 4 AngG:** „Die Abfertigung wird, soweit sie den Betrag des Dreifachen des Monatsentgeltes
  nicht übersteigt, mit der Auflösung des Dienstverhältnisses fällig; der Rest kann vom vierten Monat
  an in monatlichen im voraus zahlbaren Teilbeträgen abgestattet werden.“
* **§ 23 Abs 6 AngG:** „Wird das Dienstverhältnis durch den Tod des Angestellten aufgelöst, so
  beträgt die Abfertigung nur die Hälfte des im Absatz 1 bezeichneten Betrages und gebührt nur den
  gesetzlichen Erben, zu deren Erhaltung der Erblasser gesetzlich verpflichtet war.“
* **§ 23 Abs 7 AngG:** „Der Anspruch auf Abfertigung besteht, vorbehaltlich des § 23a, nicht, wenn
  der Angestellte kündigt, wenn er ohne wichtigen Grund vorzeitig austritt oder wenn ihn ein
  Verschulden an der vorzeitigen Entlassung trifft.“
* **§ 23a Abs 1 Z 1 lit a AngG:** „Der Anspruch auf Abfertigung besteht auch dann, wenn das
  Dienstverhältnis 1. mindestens zehn Jahre ununterbrochen gedauert hat und a) bei Männern nach
  Vollendung des 65. Lebensjahres, bei Frauen nach Vollendung des 60. Lebensjahres […] endet.“
* **§ 23a Abs 3 Satz 1 AngG:** „Weiblichen Angestellten gebührt – sofern das Dienstverhältnis
  ununterbrochen fünf Jahre gedauert hat – die Hälfte der nach § 23 Abs. 1 zustehenden Abfertigung,
  höchstens jedoch das Dreifache des monatlichen Entgelts, wenn sie 1. nach der Geburt eines lebenden
  Kindes innerhalb der Schutzfrist […] oder 2. nach der Annahme eines Kindes […] innerhalb von acht
  Wochen ihren vorzeitigen Austritt aus dem Arbeitsverhältnis erklären.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (Review 6. 12. 2026): OGH zu § 23 AngG und § 23a AngG. Das Modell setzt den Wortlaut um
und verwendet keinen Rechtssatz als Grundlage einer Aussage.

## Befunde

* **Staffel (`monatsentgelte_staffel`, `monatsentgelte_monoton`):** 0 Monatsentgelte unter drei
  Dienstjahren, dann 2, 3, 4, 6, 9 und ab 25 Jahren 12. Mehr Dienstjahre geben nie weniger.
* **Selbstkündigung (`selbstkuendigung_kein_anspruch_alt`):** Kündigt der Angestellte selbst, tritt
  er ohne wichtigen Grund aus oder wird er verschuldet entlassen, besteht kein Anspruch nach § 23,
  außer es greift § 23a (Pension, Mutterschaft). Im Modell heißt das `ausgeschlossenVorbehalt23a`.
* **Alt und neu gleichen sich bei den Ausschlussgründen (`gleichlauf_ausschlussgruende`):** Die drei
  Gründe von § 23 Abs 7 AngG (Selbstkündigung, unberechtigter Austritt, verschuldete Entlassung)
  sind genau die Gründe von § 14 Abs 2 Z 1 bis 3 BMSVG. Der Unterschied: nach altem Recht entfällt
  der Anspruch, nach neuem bleibt das Geld bei der BV-Kasse veranlagt. Beide Systeme haben eine
  Wartezeit: nach altem Recht drei Jahre ununterbrochen (§ 23 Abs 1 Satz 1, im Modell
  `monatsentgelte` ist darunter 0), nach neuem 36 Beitragsmonate (§ 14 Abs 2 Z 4 BMSVG).
* **Fälligkeit (`faellig_plus_rest`):** Bis zum Dreifachen des Monatsentgelts ist sofort fällig, der
  Rest in Raten ab dem vierten Monat; beides zusammen ergibt immer die ganze Abfertigung.
* **Mutterschaft (`mutterschaft_hoechstens_drei`):** Der Austritt nach der Geburt gibt höchstens drei
  Monatsentgelte und nie mehr als die Hälfte der Abfertigung nach Abs 1.

**Annahmen:** Dienstjahre sind vollendete Jahre. Die Abfertigung wird in Cent gerechnet, die Hälfte
ganzzahlig abgerundet. Das Entgelt für den letzten Monat ist ein Parameter (§ 23 Abs 1 Satz 2).

## Nicht modelliert

* Auflösung des Unternehmens und Unzumutbarkeit (§ 23 Abs 2), Unternehmensübergang (Abs 3),
  Anrechnung von Versicherungsleistungen (Abs 5), geringfügige Beschäftigung (Abs 1a), Teilzeit nach
  MSchG und VKG (Abs 8, § 23a Abs 4a).
* Von § 23a: Nur Abs 1 Z 1 lit a (Selbstkündigung nach Altersgrenze, `selbstkuendigungMitAnspruch`)
  und Abs 3 (Mutterschaft) sind gerechnet. Nicht modelliert sind Pension und Invalidität (Abs 1 Z 1
  lit b bis d, Z 2 bis 4), Ratenzahlung (Abs 2), Väter (Abs 4 und 5), Anrechnung von Versorgungsleistungen
  (Abs 6).
* Der Übertritt in die Abfertigung neu nach § 47 BMSVG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 23a AngG | `monatsentgelte_monoton`, `gleichlauf_ausschlussgruende`, `faellig_plus_rest`, `mutterschaft_hoechstens_drei`

namespace AustrianLawLean.AngG.AbfertigungAlt

open BMSVG.Abfertigung (Beendigung)

/-- § 23 Abs 1 Satz 1 und 2: Zahl der Monatsentgelte nach vollendeten Dienstjahren. 0 heißt: unter
    drei Jahren kein Anspruch nach Abs 1.
    @key 10008069/art1p23/abs1/satz1, 10008069/art1p23/abs1/satz2 -/
def monatsentgelte (dienstjahre : Nat) : Nat :=
  if 25 ≤ dienstjahre then 12
  else if 20 ≤ dienstjahre then 9
  else if 15 ≤ dienstjahre then 6
  else if 10 ≤ dienstjahre then 4
  else if 5 ≤ dienstjahre then 3
  else if 3 ≤ dienstjahre then 2
  else 0

/-- § 23 Abs 1 Satz 3 und 4: Anrechenbare Dienstjahre aus Angestellten-, Arbeiter- und Lehrzeit
    beim selben Dienstgeber. Lehrzeiten zählen nur, wenn das Dienstverhältnis einschließlich der
    Lehrzeit mindestens sieben Jahre gedauert hat; Lehrzeit allein begründet nichts.
    @key 10008069/art1p23/abs1/satz3, 10008069/art1p23/abs1/satz4 -/
def anrechenbareJahre (angestellt arbeiter lehre : Nat) : Nat :=
  if angestellt + arbeiter = 0 then 0
  else if 7 ≤ angestellt + arbeiter + lehre then angestellt + arbeiter + lehre
  else angestellt + arbeiter

/-- § 23 Abs 1: Betrag in Cent bei gegebenem Entgelt für den letzten Monat (Parameter). -/
def abfertigungCent (dienstjahre monatsentgeltCent : Nat) : Nat :=
  monatsentgelte dienstjahre * monatsentgeltCent

/-- Ob und wie der Anspruch besteht. `ausgeschlossenVorbehalt23a`: nach § 23 Abs 7 besteht kein
    Anspruch, außer § 23a gibt ihn ausnahmsweise. -/
inductive Anspruch where
  | gebuehrt
  | halbeAnGesetzlicheErben
  | ausgeschlossenVorbehalt23a
  deriving DecidableEq, Repr

/-- § 23 Abs 1, 6 und 7: Anspruch nach der Art der Beendigung (ohne die Fälle des § 23a). Bei
    Tod die Hälfte an bestimmte Erben (Abs 6). Selbstkündigung, unberechtigter Austritt und
    verschuldete Entlassung schließen den Anspruch aus (Abs 7), vorbehaltlich § 23a. Der Wert für
    die Kündigung bei Teilzeit nach MSchG oder VKG ist wie die Selbstkündigung angesetzt (§ 23a
    Abs 4a nicht modelliert).
    @key 10008069/art1p23/abs6, 10008069/art1p23/abs7 -/
def anspruch : Beendigung → Anspruch
  | .tod => .halbeAnGesetzlicheErben
  | .kuendigungDurchArbeitnehmer => .ausgeschlossenVorbehalt23a
  | .kuendigungDurchArbeitnehmerTeilzeitMSchGVKG => .ausgeschlossenVorbehalt23a
  | .austrittUnberechtigt => .ausgeschlossenVorbehalt23a
  | .entlassungVerschuldet => .ausgeschlossenVorbehalt23a
  | _ => .gebuehrt

/-- § 23 Abs 4: Der Teil bis zum Dreifachen des Monatsentgelts wird sofort fällig (Cent).
    @key 10008069/art1p23/abs4 -/
def sofortFaellig (gesamt monatsentgeltCent : Nat) : Nat :=
  min gesamt (3 * monatsentgeltCent)

/-- § 23 Abs 4: Der Rest kann vom vierten Monat an in Raten gezahlt werden (Cent). -/
def ratenRest (gesamt monatsentgeltCent : Nat) : Nat :=
  gesamt - sofortFaellig gesamt monatsentgeltCent

/-- § 23a Abs 3 Satz 1: Austritt einer Angestellten nach Geburt oder Annahme eines Kindes: die
    Hälfte der Abfertigung nach § 23 Abs 1, höchstens drei Monatsentgelte, wenn das Dienstverhältnis
    fünf Jahre gedauert hat. `none` heißt: kein Anspruch nach Abs 3. -/
def abfertigungMutterschaft (dienstjahre monatsentgeltCent : Nat) : Option Nat :=
  if 5 ≤ dienstjahre then
    some (min (abfertigungCent dienstjahre monatsentgeltCent / 2) (3 * monatsentgeltCent))
  else none

/-- § 23a Abs 1 Z 1 lit a: Selbstkündigung nach mindestens zehn Dienstjahren bei Männern nach 65,
    bei Frauen nach 60 Lebensjahren behält den Anspruch. (Die weiteren Fälle von Abs 1 sind nicht
    modelliert.) -/
def selbstkuendigungMitAnspruch (dienstjahre alter : Nat) (frau : Bool) : Bool :=
  decide (10 ≤ dienstjahre) && decide ((if frau then 60 else 65) ≤ alter)

/-- Beispiele: Staffel, Anrechnung, Anspruch in allen Ausgängen, Fälligkeit, Mutterschaft. -/
example :
    monatsentgelte 2 = 0 ∧ monatsentgelte 3 = 2 ∧ monatsentgelte 5 = 3 ∧ monatsentgelte 10 = 4 ∧
    monatsentgelte 15 = 6 ∧ monatsentgelte 20 = 9 ∧ monatsentgelte 25 = 12 ∧
    anrechenbareJahre 3 0 2 = 3 ∧ anrechenbareJahre 4 0 3 = 7 ∧ anrechenbareJahre 0 0 5 = 0 ∧
    abfertigungCent 6 300000 = 900000 ∧
    anspruch .kuendigungDurchArbeitgeber = .gebuehrt ∧
    anspruch .kuendigungDurchArbeitnehmer = .ausgeschlossenVorbehalt23a ∧
    anspruch .tod = .halbeAnGesetzlicheErben ∧
    sofortFaellig 1200000 300000 = 900000 ∧ ratenRest 1200000 300000 = 300000 ∧
    sofortFaellig 600000 300000 = 600000 ∧ ratenRest 600000 300000 = 0 ∧
    abfertigungMutterschaft 6 300000 = some 450000 ∧ abfertigungMutterschaft 4 300000 = none ∧
    abfertigungMutterschaft 25 300000 = some 900000 ∧
    selbstkuendigungMitAnspruch 12 60 true = true ∧ selbstkuendigungMitAnspruch 12 60 false = false := by
  decide

/-- Befund: Die Staffel mit allen Schwellen. -/
theorem monatsentgelte_staffel :
    monatsentgelte 2 = 0 ∧ monatsentgelte 3 = 2 ∧ monatsentgelte 4 = 2 ∧ monatsentgelte 5 = 3 ∧
    monatsentgelte 9 = 3 ∧ monatsentgelte 10 = 4 ∧ monatsentgelte 14 = 4 ∧ monatsentgelte 15 = 6 ∧
    monatsentgelte 19 = 6 ∧ monatsentgelte 20 = 9 ∧ monatsentgelte 24 = 9 ∧
    monatsentgelte 25 = 12 := by
  decide

/-- Befund: Mehr Dienstjahre geben nie weniger Monatsentgelte. -/
theorem monatsentgelte_monoton (a b : Nat) (h : a ≤ b) : monatsentgelte a ≤ monatsentgelte b := by
  unfold monatsentgelte
  repeat' split
  all_goals omega

/-- Befund (§ 23 Abs 7): Selbstkündigung, unberechtigter Austritt und verschuldete Entlassung
    schließen den Anspruch aus, vorbehaltlich § 23a. -/
theorem selbstkuendigung_kein_anspruch_alt :
    anspruch .kuendigungDurchArbeitnehmer = .ausgeschlossenVorbehalt23a ∧
    anspruch .austrittUnberechtigt = .ausgeschlossenVorbehalt23a ∧
    anspruch .entlassungVerschuldet = .ausgeschlossenVorbehalt23a := by
  decide

/-- Befund: Die drei Ausschlussgründe von § 23 Abs 7 AngG sind genau die von § 14 Abs 2 Z 1 bis 3
    BMSVG: Für alle Beendigungen außer Tod und Teilzeitkündigung (dort gilt je eine Sonderregel)
    schließt das alte Recht den Anspruch genau dann aus, wenn das neue Recht die Verfügung
    ausschließt (bei 36 Beitragsmonaten, damit die Wartezeit keine Rolle spielt). -/
theorem gleichlauf_ausschlussgruende (b : Beendigung) (ht : b ≠ .tod)
    (hz : b ≠ .kuendigungDurchArbeitnehmerTeilzeitMSchGVKG) :
    anspruch b = .ausgeschlossenVorbehalt23a ↔
      BMSVG.Abfertigung.ergebnis { beendigung := b, beitragsmonate := 36 }
        = .nurWeiterveranlagung := by
  cases b <;> simp_all [anspruch, BMSVG.Abfertigung.ergebnis, BMSVG.Abfertigung.ausschluss,
    BMSVG.Abfertigung.ausnahmeAbs4]

/-- Befund (§ 23 Abs 4): Sofort fälliger Teil und Raten ergeben zusammen die ganze Abfertigung. -/
theorem faellig_plus_rest (gesamt m : Nat) :
    sofortFaellig gesamt m + ratenRest gesamt m = gesamt := by
  unfold ratenRest sofortFaellig
  omega

/-- Befund (§ 23a Abs 3): Der Austritt nach der Geburt gibt höchstens drei Monatsentgelte und nie
    mehr als die Hälfte der Abfertigung nach § 23 Abs 1. -/
theorem mutterschaft_hoechstens_drei (dj m x : Nat) (h : abfertigungMutterschaft dj m = some x) :
    x ≤ 3 * m ∧ x ≤ abfertigungCent dj m / 2 := by
  unfold abfertigungMutterschaft at h
  split at h
  · cases h
    omega
  · cases h

end AustrianLawLean.AngG.AbfertigungAlt
