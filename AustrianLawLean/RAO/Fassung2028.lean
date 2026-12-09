import AustrianLawLean.Grundlagen.Datum

/-!
# Rechtsanwälte: Mitteilung von Ruhen und Erlöschen und Leistungen der Versorgungseinrichtung, Fassung bis 2027 und ab 2028 (§ 21 Abs 3, § 54 RAO)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, und die schon kundgemachte Fassung ab 1. Jänner 2028, CC BY 4.0. Rechtsanwaltsordnung (RAO):
§ 21 geltende Fassung `NOR40244474` (bis 31. Dezember 2027), künftige Fassung `NOR40280252` (ab 1. Jänner 2028); § 54 geltende Fassung `NOR40012494`
(bis 31. Dezember 2027), künftige Fassung `NOR40280272` (ab 1. Jänner 2028). Die künftigen Fassungen sind mit `--datum 2028-02-01` abgefragt; der RIS-Stichtagswechsel
liegt zwischen dem 31. Dezember 2027 und dem 1. Jänner 2028 (beide Tage abgefragt). Nach der Anmerkung im RIS zu § 36 Abs 1 Z 6 (aufgehoben) steht die Änderung in
Art 1 des BGBl. I Nr. 63/2026. Weitere Paragraphen der RAO haben ebenfalls eine Fassung ab 2028 (§§ 23, 36, 40, 48, 49, 51; nicht modelliert).

Zitate (jeweils die Änderungsstelle):
* **§ 21 Abs 3 Satz 2 RAO, geltende Fassung:** „Die Rechtsanwaltskammer hat das Ruhen oder Erlöschen der Berechtigung zur Ausübung der Rechtsanwaltschaft unverzüglich dem Österreichischen Rechtsanwaltskammertag mitzuteilen und beim Vertrauensdiensteanbieter um den Widerruf des Zertifikats zu ersuchen (Art. 24 Abs. 3 eIDAS-VO).“
* **§ 21 Abs 3 Satz 2 RAO, ab 1. Jänner 2028:** „Die Rechtsanwaltskammer hat das Ruhen oder Erlöschen der Berechtigung zur Ausübung der Rechtsanwaltschaft unverzüglich dem Österreichischen Rechtsanwaltskammertag sowie der Versorgungseinrichtung der österreichischen Rechtsanwaltschaft mitzuteilen und beim Vertrauensdiensteanbieter um den Widerruf des Zertifikats zu ersuchen (Art. 24 Abs. 3 eIDAS-VO).“
* **§ 54 RAO, geltende Fassung:** „Über einen Antrag auf Gewährung von Leistungen aus der Versorgungseinrichtung hat der Ausschuß der Rechtsanwaltskammer längstens innerhalb dreier Monate zu entscheiden.“
* **§ 54 RAO, ab 1. Jänner 2028:** „Über einen Antrag auf Gewährung von Leistungen aus der Versorgungseinrichtung hat der Ausschuss der Rechtsanwaltskammer oder gegebenenfalls der Vorstand der Versorgungseinrichtung der österreichischen Rechtsanwaltschaft längstens innerhalb dreier Monate zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "RAO §54" --gericht Justiz --text` (1 Treffer) und `"RAO §21"` (10 Treffer, alle gelesen).
* **OGH RS0125924:** Streitigkeiten über Ansprüche eines Rechtsanwalts auf Versorgungsleistungen nach den §§ 49 ff RAO sind in der Zuständigkeitsregelung des § 65 ASGG nicht angeführt (kein Rechtssatz zur Frist des § 54; für das Modell ohne Bedeutung).
* **OGH RS0072107:** „Die Regelung des § 21 RAO stellt eine reine Ordnungsvorschrift dar. Die dort normierte Anzeigepflicht dient nur der Evidenthaltung der im Kammersprengel tätigen Rechtsanwälte.“ Der Satz betrifft die Anzeige der Übersiedlung (Abs 1), nicht die Mitteilung nach Abs 3.

## Befunde

* Die künftige Fassung **ändert nur die Empfänger und die Zuständigkeit, nicht die Frist**: Ab 1. Jänner 2028 muss die Rechtsanwaltskammer auch die Versorgungseinrichtung vom Ruhen oder Erlöschen verständigen (`neu_erweitert_alt`, `versorgungseinrichtung_nur_ab_2028`), und über einen Leistungsantrag kann „gegebenenfalls“ auch der Vorstand der Versorgungseinrichtung entscheiden; die Dreimonatsfrist bleibt (`frist_gleich_in_beiden_fassungen`).
* Welche Fassung an einem Tag gilt, zeigt `fassungAm`: der 31. Dezember 2027 gehört noch zur geltenden, der 1. Jänner 2028 zur künftigen Fassung (`wechsel_am_1_jaenner_2028`).

## Annahmen und Lesarten

* „Gegebenenfalls“ (§ 54 ab 2028) sagt nicht, wann der Vorstand der Versorgungseinrichtung statt des Ausschusses entscheidet; das Modell nennt beide als mögliche Stellen (`moeglicheStellen`) und entscheidet nicht (**Issue-Kandidat**).
* **Fristende:** „längstens innerhalb dreier Monate“ wird mit der Klemmregel (`Datum.plusMonate`) gerechnet, Fristende ist der Tag mit der gleichen Tageszahl drei Monate später. Das Gesetz nennt keine Regel über Beginn und Ende der Frist; ob die Frist mit dem Einlangen des Antrags beginnt, ist ebenfalls nicht gesagt. Das ist eine **Lesart**.
* Die Satzung der Versorgungseinrichtungen (§ 36 Abs 1 Z 6) und die Leistungen im Einzelnen stehen nicht im Wortlaut der beiden Bestimmungen.

## Nicht modelliert

* Die übrigen Absätze von § 21 (Kanzleisitz, Anwaltssignatur, Urkundenarchiv), die Satzung und die Leistungen der Versorgungseinrichtung, die anderen Änderungen zum 1. Jänner 2028.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.RAO.Fassung2028

open AustrianLawLean.Grundlagen

/-- Die beiden kundgemachten Fassungen von § 21 Abs 3 und § 54 RAO. -/
inductive Fassung where
  /-- Geltende Fassung bis 31. Dezember 2027. -/
  | bis2027
  /-- Fassung ab 1. Jänner 2028. -/
  | ab2028
  deriving DecidableEq, Repr

/-- Stellen, die im Zusammenhang mit § 21 Abs 3 und § 54 RAO vorkommen. -/
inductive Stelle where
  /-- Der Österreichische Rechtsanwaltskammertag. -/
  | rechtsanwaltskammertag
  /-- Die Versorgungseinrichtung der österreichischen Rechtsanwaltschaft. -/
  | versorgungseinrichtung
  /-- Der Ausschuss der Rechtsanwaltskammer. -/
  | ausschussKammer
  /-- Der Vorstand der Versorgungseinrichtung der österreichischen Rechtsanwaltschaft. -/
  | vorstandVersorgungseinrichtung
  deriving DecidableEq, Repr

/-- § 21 Abs 3 Satz 2 RAO: Empfänger der unverzüglichen Mitteilung über Ruhen oder Erlöschen der Berechtigung, in beiden Fassungen. Mitteilen muss sie die Rechtsanwaltskammer, nicht die Rechtsanwältin oder der Rechtsanwalt. -/
def mitteilungsempfaenger : Fassung → List Stelle
  | .bis2027 => [.rechtsanwaltskammertag]
  | .ab2028 => [.rechtsanwaltskammertag, .versorgungseinrichtung]

/-- § 54 RAO: Stellen, die über einen Antrag auf Leistungen aus der Versorgungseinrichtung entscheiden können, in beiden Fassungen. Ab 2028 „gegebenenfalls“ auch der Vorstand; wann, sagt der Wortlaut nicht. -/
def moeglicheStellen : Fassung → List Stelle
  | .bis2027 => [.ausschussKammer]
  | .ab2028 => [.ausschussKammer, .vorstandVersorgungseinrichtung]

/-- § 54 RAO: Entscheidungsfrist in Monaten, in beiden Fassungen („längstens innerhalb dreier Monate“). -/
def entscheidungsfristMonate : Fassung → Nat
  | .bis2027 => 3
  | .ab2028 => 3

/-- § 54 RAO (Lesart, siehe Dateikopf): Letzter Tag der Entscheidungsfrist bei Antrag am Tag `antrag`. -/
def entscheidungsfristEnde (f : Fassung) (antrag : Datum) : Datum := antrag.plusMonate (entscheidungsfristMonate f)

/-- Die Fassung, die an einem Tag gilt: ab 1. Jänner 2028 die künftige. -/
def fassungAm (tag : Datum) : Fassung :=
  if (Datum.mk 2028 1 1).le tag then .ab2028 else .bis2027

/-- Befund: Die künftige Fassung nennt alle Empfänger der geltenden und die Versorgungseinrichtung dazu. -/
theorem neu_erweitert_alt (s : Stelle) (h : s ∈ mitteilungsempfaenger .bis2027) : s ∈ mitteilungsempfaenger .ab2028 := by
  simp only [mitteilungsempfaenger, List.mem_cons, List.not_mem_nil, or_false] at *
  simp [h]

/-- Befund: Die Versorgungseinrichtung ist nur in der Fassung ab 2028 zu verständigen. -/
theorem versorgungseinrichtung_nur_ab_2028 (f : Fassung) :
    Stelle.versorgungseinrichtung ∈ mitteilungsempfaenger f ↔ f = .ab2028 := by
  cases f <;> simp [mitteilungsempfaenger]

/-- Befund: Die Dreimonatsfrist ist in beiden Fassungen gleich; das Fristende ist für jeden Antrag dasselbe. -/
theorem frist_gleich_in_beiden_fassungen (antrag : Datum) :
    entscheidungsfristEnde .bis2027 antrag = entscheidungsfristEnde .ab2028 antrag := by
  rfl

/-- Befund: Der Vorstand der Versorgungseinrichtung kommt als entscheidende Stelle erst ab 2028 in Betracht. -/
theorem vorstand_nur_ab_2028 (f : Fassung) :
    Stelle.vorstandVersorgungseinrichtung ∈ moeglicheStellen f ↔ f = .ab2028 := by
  cases f <;> simp [moeglicheStellen]

/-- Befund: Der 31. Dezember 2027 gehört zur geltenden, der 1. Jänner 2028 zur künftigen Fassung. -/
theorem wechsel_am_1_jaenner_2028 :
    fassungAm ⟨2027, 12, 31⟩ = .bis2027 ∧ fassungAm ⟨2028, 1, 1⟩ = .ab2028 ∧ fassungAm ⟨2026, 12, 9⟩ = .bis2027 := by
  decide

example :
    mitteilungsempfaenger .bis2027 = [.rechtsanwaltskammertag] ∧
    mitteilungsempfaenger .ab2028 = [.rechtsanwaltskammertag, .versorgungseinrichtung] ∧
    moeglicheStellen .ab2028 = [.ausschussKammer, .vorstandVersorgungseinrichtung] := by
  decide

/-- Antrag am 30. November 2027: die Frist endet am 29. Februar 2028 (Schaltjahr, Klemmregel, Lesart), in beiden Fassungen. -/
example :
    entscheidungsfristEnde .bis2027 ⟨2027, 11, 30⟩ = ⟨2028, 2, 29⟩ ∧ entscheidungsfristEnde .ab2028 ⟨2027, 11, 30⟩ = ⟨2028, 2, 29⟩ := by
  decide

end AustrianLawLean.RAO.Fassung2028
