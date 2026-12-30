import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Landessanitätsratsgesetz: Wiederbestellung, Beschlussfähigkeit, Abstimmung, Einberufung und Geschäftsordnung (§§ 2, 5, 6, 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer `20000302`). Dokumentnummern je Bestimmung:
§ 2 `LWI40005486`, § 5 `LWI40005489`, § 6 `LWI40005490`, § 9 `LWI40005493`. Das Gesetz gilt seit 1. März 2004 (§ 11 Abs 1: mit dem der
Kundmachung folgenden Monatsersten; Einzelheiten unten im Abschnitt „Geltungsbeginn“).

Zitate (wörtlich; Quelle aller Zitate: Rechtsinformationssystem des Bundes, RIS, CC BY 4.0):
* **§ 2 Abs 2** (`LWI40005486`): „Ihre Amtsdauer beträgt drei Jahre, wobei eine Wiederbestellung nach Maßgabe des Abs. 3 zulässig ist.“
* **§ 2 Abs 3** (`LWI40005486`): „Ein ordentliches Mitglied darf nicht für mehr als drei zeitlich aufeinanderfolgende Funktionsperioden
  bestellt werden. Nach Verstreichen zumindest einer weiteren Funktionsperiode ist eine neuerliche Wiederbestellung für bis zu drei
  Funktionsperioden zulässig.“
* **§ 5 Abs 4** (`LWI40005489`): „In dringenden Fällen oder auf Antrag von drei ordentlichen Mitgliedern hat der Vorsitzende den
  Landessanitätsrat längstens innerhalb von zwei Wochen zu einer außerordentlichen Sitzung einzuberufen.“
* **§ 6 Abs 1** (`LWI40005490`): „Zur Beschlussfähigkeit ist die Anwesenheit des Vorsitzenden oder seines Stellvertreters sowie von
  mindestens acht weiteren ordentlichen Mitgliedern des Landessanitätsrates erforderlich.“
* **§ 6 Abs 2** (`LWI40005490`): „Zu einem gültigen Beschluss ist die einfache Stimmenmehrheit der anwesenden stimmberechtigten Mitglieder
  des Landessanitätsrates notwendig. Stimmenthaltungen sind unzulässig. Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden, der
  sonst nicht seine Stimme abgibt.“
* **§ 6 Abs 3** (`LWI40005490`): „Die Abstimmung geschieht in der Regel durch Erheben der Hand. In Angelegenheiten des § 1 Abs. 2 ist auf
  Verlangen von zumindest drei stimmberechtigten Mitgliedern des Landessanitätsrates die Abstimmung geheim mit Stimmzettel vorzunehmen.“
* **§ 9 Abs 2** (`LWI40005493`): „Die Geschäftsordnung ist der Landesregierung anzuzeigen und gilt als genehmigt, wenn sie nicht innerhalb
  von drei Monaten ab Einlangen der Anzeige untersagt wird.“

Fassung: § 2 (`LWI40005486`), § 5 (`LWI40005489`), § 6 (`LWI40005490`), § 9 (`LWI40005493`), alle ab 1. März 2004.

## Geltungsbeginn

Das Gesetz ist seit 1. März 2004 in Kraft (§ 11 Abs 1, Monatserster nach der Kundmachung). Die Abschnitte, die das Modell rechnet, sind
seither unverändert (RIS: keine früheren Fassungen für §§ 2, 5, 6, 9). Die Übergangsregel des § 11 Abs 3 (Bestellung innerhalb von drei
Monaten; bis zur Konstituierung bleiben die bisherigen Mitglieder im Amt) ist eine Ordnungsvorschrift ohne Rechtsfolge und wird nicht
modelliert. § 11 Abs 2 hebt die §§ 9 bis 13 des Reichssanitätsgesetzes 1870 als Landesrecht auf; das Modell rechnet damit nicht.

## Rechtsprechung

Abfragen am 30. Dezember 2026 beim RIS (Justiz, Vwgh, Vfgh, Lvwg) nach „Landessanitätsrat“ und „Landessanitätsratsgesetz“: keine Entscheidung betrifft das Wiener Landessanitätsratsgesetz. Die Treffer zum Landessanitätsrat betreffen Tirol, Steiermark und Kärnten (Krankenanstaltenrecht, Anhörung und Gutachten). Das Modul stützt sich auf keine Entscheidung.

## Annahmen

* **Zählwerte sind Eingaben.** Anzahl der aufeinanderfolgenden Funktionsperioden und der Pausen, Anzahl der anwesenden Mitglieder,
  Stimmenzahlen und Tage sind Eingaben, keine Voreinstellungen.
* **„Weitere“ Mitglieder (§ 6 Abs 1)** (Lesart): Vorsitzender und Stellvertreter zählen nicht mit, auch wenn nur einer von beiden
  anwesend ist.
* **Stimmen (§ 6 Abs 2)** (Lesart): Die Ja- und Nein-Stimmen zählen die stimmberechtigten Anwesenden ohne den Vorsitzenden; er gibt seine
  Stimme nur bei Gleichstand ab. Das Gesetz kennt keine Stimmenthaltung, daher zählen nur diese beiden Stimmen.
* **COVID-19 (2020)**: Einberufung und Geschäftsordnungsfrist sind keine Verfahrensfristen vor einer Behörde oder einem Gericht; die Fristenunterbrechung 2020 erfasst sie nicht (Lesart).
* **Befangenheit (§ 6 Abs 5)** ist eine Tatfrage nach § 7 AVG und nicht modelliert: Die Zählwerte sind schon ohne befangene Mitglieder.
* **Antrag (§ 5 Abs 4)**: Die Einberufung folgt auf einen Antrag von drei ordentlichen Mitgliedern oder in dringenden Fällen; welcher
  Fall vorliegt, ist Eingabe (nicht modelliert). Ob eine spätere Einberufung an einem Werktag verspätet ist, sagt das Gesetz nicht:
  das Modell antwortet `offen`, nie `nein`.
* **Einberufungsfrist (§ 5 Abs 4)** (Lesart): Die Frist läuft vom Tag des Antrags; ein Ablauf an einem Samstag, Sonntag oder Feiertag ist im
  Landesrecht nicht geregelt, daher bleibt jede spätere Einberufung `offen` und wird nicht als verspätet gewertet.
* **Fiktive Genehmigung (§ 9 Abs 2)** (Lesart): „Ab Einlangen“ zählt der Tag des Einlangens nicht mit, die drei Monate enden mit dem
  gleichnamigen Tag des dritten Monats danach; ob die Frist sich verschiebt, sagt das Gesetz nicht (keine Verschiebung im Modell).

## Befunde

* **Vierte Wiederbestellung nur nach Pause (`wiederbestellbar`)**: Nach drei aufeinanderfolgenden Funktionsperioden ist eine weitere
  Bestellung ohne Pause ausgeschlossen. Nach einer Pause von mindestens einer Funktionsperiode beginnt eine neue Reihe mit bis zu drei
  Funktionsperioden. Das Modell zählt die Reihe nach der Pause neu.
* **Beschlussfähigkeit verlangt beides (`beschlussfaehig`)**: Ohne Vorsitz oder Stellvertreter ist der Landessanitätsrat nicht
  beschlussfähig, auch mit beliebig vielen anwesenden Mitgliedern (§ 6 Abs 1). Acht weitere ordentliche Mitglieder genügen dazu.
* **Gleichstand entscheidet allein der Vorsitz (`beschluss`)**: Bei gleicher Zahl von Ja- und Nein-Stimmen hängt der Ausgang allein an der
  Stimme des Vorsitzenden; sonst entscheidet die Mehrheit. Stimmenthaltungen gibt es nicht.
* **Geheime Abstimmung als Ausnahme (`geheimAbstimmung`)**: Die Abstimmung geschieht in der Regel durch Handzeichen; geheim ist sie bei
  Angelegenheiten des § 1 Abs 2 auf Verlangen von drei stimmberechtigten Mitgliedern. Die Wahl des Vorsitzes nach § 3 Abs 1 ist geheim und
  nicht modelliert.
* **Einberufung innerhalb von zwei Wochen (`einberufungRechtzeitig`)**: Der Tag des Antrags zählt nicht mit; der vierzehnte Tag danach ist der
  letzte rechtzeitige Tag. Späteres Einberufen ist nicht als verspätet, sondern `offen` beantwortet (siehe Annahmen).
* **Fiktive Genehmigung der Geschäftsordnung (`geschaeftsordnungFiktiv`)**: Die Geschäftsordnung gilt erst nach Ablauf der drei Monate
  als genehmigt, wenn bis dahin keine Untersagung erfolgt ist. Eine Untersagung innerhalb der Frist verhindert die Fiktion, eine Untersagung
  nach dem Ende der Frist ist ohne Wirkung. Das Modell gibt bis zum Ende der Frist und noch sieben Tage danach `offen` aus.

## Nicht modelliert

* **§ 1 Abs 1 bis 3 (Aufgaben, Gutachten, Anträge):** Keine Rechtsfolge, die eine Rechnung verlangt; die Gutachten über Reihungen
  von Bewerbern sind Wertungen.
* **§ 2 Abs 1 (Zusammensetzung):** Die Zahl von fünfzehn ordentlichen Mitgliedern und dem Landessanitätsdirektor ist im Modell nicht
  festgelegt (außerordentliche Mitglieder sind eigene Gremien ohne Zahl).
* **§ 2 Abs 2 (Vorschlagsrecht der Körperschaften), § 2 Abs 4 und 5 (Angelobung, Beiziehung):** Verfahren ohne Zahl oder Frist.
* **§ 2 Abs 6 (Geschlechterparität):** Zusammensetzung, kein Zähler in diesem Modell.
* **§ 3 (Vorsitz und Stellvertretung):** Die Reihung nach Dienst- und Lebensjahren bei Gleichstand ist eine eigene Liste; nicht modelliert.
* **§ 4 (Rechte und Pflichten, Geheimhaltung):** Geheimhaltung nach Art 22a Abs 2 B-VG ist eine Wertung; die Stimmrechte der
  außerordentlichen Mitglieder sind ein eigener Zuschnitt.
* **§ 5 Abs 1 bis 3 (Teilnahme, Beiziehung, Einladung):** Verfahren ohne Rechnung.
* **§ 6 Abs 4 (Meinung zu Protokoll), § 6 Abs 5 (Befangenheit):** Siehe Annahmen.
* **§ 7 und § 8 (Schriftführer, Geschäftsführung):** Organisation.
* **§ 9 Abs 1 und 3 (Inhalt der Geschäftsordnung, Untersagung bei Widerspruch):** Die Prüfung auf Widerspruch zu Gesetzen ist eine
  Wertung und nicht modelliert.
* **§ 10 (sprachliche Gleichbehandlung):** Auslegungsregel ohne Rechtsfolge.
* **§ 11 Abs 2 und 3:** siehe Geltungsbeginn.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 5, 6, 9 Wiener Landessanitätsratsgesetz | `wiederbestellbar`, `beschluss`, `geschaeftsordnungFiktiv`

namespace AustrianLawLean.WrLSRG.Landessanitaetsrat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Reihe der aufeinanderfolgenden Funktionsperioden nach einer Pause: `laufende` ist die Zahl der bisher ununterbrochen
    bestellten Funktionsperioden, `pausen` die Zahl der seither verstrichenen vollen Funktionsperioden. Nach mindestens einer Pause
    beginnt die Reihe neu (§ 2 Abs 3 Satz 2). @key 20000302/p2/abs3 -/
def laufendeReihe (laufende pausen : Nat) : Nat :=
  if 1 ≤ pausen then 0 else laufende

/-- Darf ein ordentliches Mitglied wieder bestellt werden? Höchstens drei aufeinanderfolgende Funktionsperioden (§ 2 Abs 3 Satz 1),
    nach einer Pause bis zu drei neue (Satz 2). Eine Zahlenfrage, keine Wertung. @key 20000302/p2/abs3
    @nicht-modelliert 20000302/p2/abs1: Zahl der Mitglieder und außerordentliche Mitglieder, keine Rechnung im Modell
    @nicht-modelliert 20000302/p2/abs2: Amtsdauer von drei Jahren und Bestellung durch die Landesregierung; das Ende einer Periode wird nicht gerechnet
    @nicht-modelliert 20000302/p2/abs4: Verbleib bis zur Angelobung, keine Frist
    @nicht-modelliert 20000302/p2/abs5: Beiziehung nicht-ständiger Mitglieder durch Beschluss, Verfahren
    @nicht-modelliert 20000302/p2/abs6: Zusammensetzung aus Frauen und Männern, keine Rechnung -/
def wiederbestellbar (laufende pausen : Nat) : Bool :=
  laufendeReihe laufende pausen < 3

theorem wiederbestellbar_dritte_ohne_pause : wiederbestellbar 2 0 = true := by decide

/-- Nach einer Pause beginnt die Reihe bei null, nicht bei eins (§ 2 Abs 3 Satz 2). -/
theorem laufendeReihe_nach_pause : laufendeReihe 3 1 = 0 ∧ laufendeReihe 2 2 = 0 := by
  constructor <;> rfl

theorem wiederbestellbar_vierte_ohne_pause_nicht : wiederbestellbar 3 0 = false := by decide

theorem wiederbestellbar_nach_pause_neu : wiederbestellbar 3 1 = true ∧ wiederbestellbar 3 2 = true := by decide

/-- Ohne Pause zählt allein die bisherige Reihe: bis zur dritten Funktionsperiode ja, danach nein. -/
theorem wiederbestellbar_ohne_pause (l : Nat) : wiederbestellbar l 0 = decide (l < 3) := by
  simp [wiederbestellbar, laufendeReihe]

/-- Beschlussfähigkeit (§ 6 Abs 1): Vorsitz oder Stellvertreter anwesend und mindestens acht weitere ordentliche Mitglieder
    (Lesart: ohne den Vorsitzenden und seinen Stellvertreter). @key 20000302/p6/abs1 -/
def beschlussfaehig (vorsitzOderStellvertreter : Bool) (weitere : Nat) : Bool :=
  vorsitzOderStellvertreter && decide (8 ≤ weitere)

theorem beschlussfaehig_acht_weitere : beschlussfaehig true 8 = true ∧ beschlussfaehig true 7 = false := by decide

theorem wrlsrg_beschlussfaehig_ohne_vorsitz : beschlussfaehig false 20 = false := by decide

/-- Ausgang einer Abstimmung. Stimmenthaltungen gibt es nicht (§ 6 Abs 2 Satz 2). -/
inductive Ergebnis where
  | angenommen
  | abgelehnt
  deriving DecidableEq, Repr

/-- Beschluss (§ 6 Abs 2): einfache Mehrheit der abgegebenen Stimmen. `ja` und `nein` zählen die stimmberechtigten Anwesenden ohne den
    Vorsitzenden (Lesart). `vorsitzJa` ist nur bei Gleichstand maßgeblich: der Vorsitzende gibt sonst keine Stimme ab.
    @key 20000302/p6/abs2
    @nicht-modelliert 20000302/p6/abs4: Meinung zu Protokoll, keine Rechtsfolge
    @nicht-modelliert 20000302/p6/abs5: Befangenheit ist eine Tatfrage nach § 7 AVG, als Eingabe nicht modelliert -/
def beschluss (ja nein : Nat) (vorsitzJa : Bool) : Ergebnis :=
  if nein < ja then .angenommen
  else if ja < nein then .abgelehnt
  else if vorsitzJa then .angenommen else .abgelehnt

theorem beschluss_mehrheit : beschluss 4 3 false = .angenommen ∧ beschluss 3 4 true = .abgelehnt := by decide

/-- Bei Gleichstand hängt der Ausgang allein an der Stimme des Vorsitzenden. Beispiel: vier zu vier. -/
theorem beschluss_gleichstand_nur_vorsitz (n : Nat) :
    beschluss n n true = .angenommen ∧ beschluss n n false = .abgelehnt := by
  constructor <;> simp [beschluss]

example : beschluss 4 4 true = .angenommen ∧ beschluss 4 4 false = .abgelehnt := by decide

/-- Geheime Abstimmung als Ausnahme vom Handzeichen (§ 6 Abs 3, das in der Regel gilt): bei Angelegenheiten des § 1 Abs 2 auf Verlangen
    von mindestens drei stimmberechtigten Mitgliedern. Die Wahl des Vorsitzes (§ 3 Abs 1) ist nicht hier erfasst. @key 20000302/p6/abs3 -/
def geheimAbstimmung (personal : Bool) (verlangen : Nat) : Bool :=
  personal && decide (3 ≤ verlangen)

theorem geheim_drei_personal : geheimAbstimmung true 3 = true ∧ geheimAbstimmung true 2 = false := by decide

theorem geheim_nie_ohne_personal (n : Nat) : geheimAbstimmung false n = false := by
  simp [geheimAbstimmung]

/-- Letzter rechtzeitiger Tag der Einberufung einer außerordentlichen Sitzung (§ 5 Abs 4): der vierzehnte Tag nach dem Antrag. Der
    Antragstag zählt nicht mit (Lesart). @key 20000302/p5/abs4 -/
def einberufungsFrist (antrag : Datum) : Datum :=
  antrag.plusTage 14

/-- Einberufung nach § 5 Abs 4: rechtzeitig bis zum letzten Tag der Frist. Später ist das nicht als verspätet festgestellt, sondern
    `offen`, weil das Landesrecht den Ablauf an einem Samstag, Sonntag oder Feiertag nicht regelt. @key 20000302/p5/abs4
    @nicht-modelliert 20000302/p5/abs1: Teilnahme an den Sitzungen, keine Frist und keine Rechtsfolge im Modell
    @nicht-modelliert 20000302/p5/abs2: Beiziehung sachkundiger Personen, Rechtsfolge fehlt
    @nicht-modelliert 20000302/p5/abs3: Einladung und Tagesordnung, keine Frist im Gesetz -/
def einberufungRechtzeitig (antrag einberufung : Datum) : Wertung :=
  if Datum.le einberufung (einberufungsFrist antrag) then .ja else .offen

theorem einberufung_am_vierzehnten_tag : einberufungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩ = .ja := by decide

theorem einberufung_am_fuenfzehnten_tag : einberufungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ = .offen := by decide

/-- Eine Einberufung wird nie als verspätet beantwortet: die Antwort ist nie `nein`. -/
theorem einberufung_nie_nein (antrag einberufung : Datum) : einberufungRechtzeitig antrag einberufung ≠ .nein := by
  unfold einberufungRechtzeitig
  split <;> simp

/-- Fiktive Genehmigung der Geschäftsordnung (§ 9 Abs 2): gilt als genehmigt, wenn sie nicht innerhalb von drei Monaten ab Einlangen
    untersagt wird. Die Frist endet mit dem gleichnamigen Tag des dritten Monats danach (Lesart; fehlt er, der Monatsletzte). Ob ein
    Wochenende oder ein Feiertag das Ende verschiebt, regelt das Landesrecht nicht: bis sieben Tage nach dem Ende ist die Antwort `offen`.
    `untersagt` (Eingabe): ob bis zum Ende der Frist eine Untersagung erfolgt ist. `.nein` der Antwort heißt hier nur: die Fiktion
    tritt nicht ein. @key 20000302/p9/abs2
    @nicht-modelliert 20000302/p9/abs1: Inhalt der Geschäftsordnung, Organisation ohne Rechnung
    @nicht-modelliert 20000302/p9/abs3: Untersagung wegen Widerspruchs zu Gesetzen ist eine Wertung, als Eingabe nicht modelliert -/
def geschaeftsordnungFiktiv (einlangen heute : Datum) (untersagt : Wertung) : Wertung :=
  match untersagt with
  | .ja => .nein
  | .nein => if Datum.lt ((einlangen.plusMonate 3).plusTage 7) heute then .ja else .offen
  | .offen => .offen

example : geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 10⟩ .nein = .offen := by decide

example : geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ .nein = .offen := by decide

example : geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 17⟩ .nein = .offen := by decide

example : geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 18⟩ .nein = .ja := by decide

example : geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ .ja = .nein := by decide

example : geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ .offen = .offen := by decide

/-- Monatsletzter: Einlangen am 30. November, die Frist endet am 28. Februar (Lesart, Klemmregel des Datums). -/
example : geschaeftsordnungFiktiv ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ .nein = .offen ∧
    geschaeftsordnungFiktiv ⟨2026, 11, 30⟩ ⟨2027, 3, 8⟩ .nein = .ja := by decide

end AustrianLawLean.WrLSRG.Landessanitaetsrat
