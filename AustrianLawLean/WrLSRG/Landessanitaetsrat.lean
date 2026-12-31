import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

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
Monaten; bis zur Konstituierung bleiben die bisherigen Mitglieder im Amt) betrifft nur die erste Bestellung 2004 und wird nicht
modelliert. § 11 Abs 2 hebt die §§ 9 bis 13 des Reichssanitätsgesetzes 1870 als Landesrecht auf; das Modell rechnet damit nicht.

## Rechtsprechung

Abfragen am 30. Dezember 2026 beim RIS (Justiz, Vwgh, Vfgh, Lvwg) nach „Landessanitätsrat“ und „Landessanitätsratsgesetz“: keine Entscheidung betrifft das Wiener Landessanitätsratsgesetz. Die Treffer zum Landessanitätsrat betreffen Tirol, Steiermark und Kärnten (Krankenanstaltenrecht, Anhörung und Gutachten). Das Modul stützt sich auf keine Entscheidung.

## Annahmen

* **Zählwerte sind Eingaben.** Anzahl der aufeinanderfolgenden Funktionsperioden und der Pausen, Anzahl der anwesenden Mitglieder,
  Stimmenzahlen und Tage sind Eingaben, keine Voreinstellungen.
* **„Weitere“ Mitglieder (§ 6 Abs 1)** (Lesart): Wer die erste Voraussetzung erfüllt (Vorsitz oder Stellvertretung), zählt nicht
  unter den acht. Sind beide anwesend, lässt sich „weiteren“ so lesen, dass der Stellvertreter mitzählt, oder so, dass er nicht
  mitzählt: Wo es darauf ankommt (sieben übrige Mitglieder), antwortet das Modell `offen`.
* **Stimmen (§ 6 Abs 2)** (Lesart): Die Ja- und Nein-Stimmen zählen die stimmberechtigten Anwesenden ohne den Vorsitzenden; er gibt seine
  Stimme nur bei Gleichstand ab. Das Gesetz kennt keine Stimmenthaltung, daher zählen nur diese beiden Stimmen. Die
  Beschlussfähigkeit (§ 6 Abs 1) ist vorausgesetzt; wer den Vorsitz nach § 3 Abs 2 übernimmt, gilt als Vorsitzender.
* **COVID-19 (2020)**: Einberufung und Geschäftsordnungsfrist sind keine Verfahrensfristen vor einer Behörde oder einem Gericht; die Fristenunterbrechung 2020 erfasst sie nicht (Lesart;
  Gegenlesart: Die drei Monate des § 9 Abs 2 laufen der Landesregierung als Behörde, dann endeten sie für Anzeigen aus dem Frühjahr
  2020 später, als das Modell rechnet).
* **Befangenheit (§ 6 Abs 5)** ist eine Tatfrage nach § 7 AVG und nicht modelliert: Die Zählwerte sind schon ohne befangene Mitglieder.
* **Anlass (§ 5 Abs 4)**: Die Frist gilt für dringende Fälle und für den Antrag von drei ordentlichen Mitgliedern. Dass ein
  solcher Anlass vorliegt, ist vorausgesetzt; Eingabe ist der Tag, an dem er entsteht.
* **Einberufungsfrist (§ 5 Abs 4)** (Lesart): „Einzuberufen“ meint den Tag der Einberufung, nicht den Tag der Sitzung. Der Tag des
  Anlasses zählt nicht mit. Ob ein Ablauf an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt das Gesetz
  nicht: beide Enden werden gerechnet, dazwischen `offen`.
* **Fiktive Genehmigung (§ 9 Abs 2)** (Lesart): Die drei Monate enden mit dem gleichnamigen Tag des dritten Monats nach dem
  Einlangen. Ob ein Ablauf an einem freien Tag auf den nächsten Werktag rückt, sagt das Gesetz nicht: beide Enden werden gerechnet.
  Die Eingabe `untersagt` meint nur eine Untersagung innerhalb der Frist.

## Befunde

Die Sätze entfalten die Definitionen (ausgewiesen); sie halten die Grenzen fest.

* **Vierte Funktionsperiode nur nach Pause (`wiederbestellbar`)**: Nach drei aufeinanderfolgenden Funktionsperioden ist eine weitere
  Bestellung ohne Pause ausgeschlossen. Nach einer Pause von mindestens einer Funktionsperiode beginnt eine neue Reihe mit bis zu drei
  Funktionsperioden.
* **Beschlussfähigkeit verlangt den Vorsitz (`beschlussfaehig`)**: Ohne Vorsitz und Stellvertreter ist der Landessanitätsrat bei keiner
  Zahl von übrigen Mitgliedern beschlussfähig (§ 6 Abs 1).
* **Gleichstand entscheidet der Vorsitz (`beschluss`)**: Bei gleicher Zahl von Ja- und Nein-Stimmen entscheidet die Stimme des
  Vorsitzenden, sonst die Mehrheit.
* **Geheime Abstimmung (`geheimAbstimmung`)**: Zwingend geheim ist sie nach § 6 Abs 3 nur in Angelegenheiten des § 1 Abs 2 auf
  Verlangen von drei stimmberechtigten Mitgliedern. Die Wahl des Vorsitzes nach § 3 Abs 1 ist geheim und nicht modelliert.
* **Einberufung binnen zwei Wochen (`einberufungRechtzeitig`)**: Bis zum vierzehnten Tag nach dem Anlass rechtzeitig, danach
  verspätet; fällt dieser Tag auf einen freien Tag, ist es bis zum nächsten Werktag `offen`.
* **Fiktive Genehmigung der Geschäftsordnung (`geschaeftsordnungFiktiv`)**: Ohne Untersagung innerhalb der drei Monate gilt die
  Geschäftsordnung nach deren Ablauf als genehmigt.

## Nicht modelliert

* **§ 1 Abs 1 bis 3 (Aufgaben, Gutachten, Anträge):** Keine Rechtsfolge, die eine Rechnung verlangt; die Gutachten über Reihungen
  von Bewerbern sind Wertungen.
* **§ 2 Abs 1 (Zusammensetzung):** Die Zahl von fünfzehn ordentlichen Mitgliedern und dem Landessanitätsdirektor ist im Modell nicht
  festgelegt; für außerordentliche Mitglieder nennt das Gesetz keine Zahl.
* **§ 2 Abs 2 (Vorschlagsrecht der Körperschaften), § 2 Abs 4 und 5 (Angelobung, Beiziehung):** Verfahren ohne Zahl oder Frist.
* **§ 2 Abs 6 (Geschlechterparität):** Zusammensetzung, kein Zähler in diesem Modell.
* **§ 3 (Vorsitz):** Die Wahl und die Nachfolge im Vorsitz nach Dienst- und Lebensjahren sind nicht modelliert.
* **§ 4 (Rechte und Pflichten, Geheimhaltung):** Geheimhaltung nach Art 22a Abs 2 B-VG ist eine Wertung; die Stimmrechte der
  außerordentlichen Mitglieder (§ 4 Abs 3) sind nicht modelliert; `beschluss` erhält nur die Zahl der abgegebenen Stimmen.
* **§ 5 Abs 1 bis 3 (Teilnahme, Beiziehung, Einladung):** Verfahren ohne Rechnung.
* **§ 6 Abs 4 (Meinung zu Protokoll), § 6 Abs 5 (Befangenheit):** Siehe Annahmen.
* **§ 7 und § 8 (Schriftführer, Geschäftsführung):** Organisation.
* **§ 9 Abs 1 und 3 (Inhalt der Geschäftsordnung, Untersagung bei Widerspruch):** Die Prüfung auf Widerspruch zu Gesetzen ist eine
  Wertung und nicht modelliert.
* **§ 10 (sprachliche Gleichbehandlung):** Auslegungsregel ohne Rechtsfolge.
* **§ 11 Abs 2 und 3** (Aufhebung alten Rechts, erste Bestellung, Weiteramtieren bis zur Konstituierung): siehe Geltungsbeginn.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 5, 6, 9 Wiener Landessanitätsratsgesetz | `wiederbestellbar_ohne_pause`, `beschluss_gleichstand_nur_vorsitz`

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

/-- Beschlussfähigkeit (§ 6 Abs 1): Vorsitz oder Stellvertreter anwesend und mindestens acht weitere ordentliche Mitglieder.
    `uebrige` zählt die anwesenden ordentlichen Mitglieder ohne Vorsitzenden und Stellvertreter. Sind beide anwesend und genau
    sieben übrige da, hängt das Ergebnis an der Lesart von „weiteren“: `offen`. @key 20000302/p6/abs1 -/
def beschlussfaehig (vorsitz stellvertreter : Bool) (uebrige : Nat) : Wertung :=
  if !(vorsitz || stellvertreter) then .nein
  else if 8 ≤ uebrige then .ja
  else if vorsitz && stellvertreter && uebrige == 7 then .offen
  else .nein

theorem beschlussfaehig_grenze : beschlussfaehig true false 8 = .ja ∧ beschlussfaehig true false 7 = .nein ∧
    beschlussfaehig true true 7 = .offen ∧ beschlussfaehig true true 6 = .nein ∧ beschlussfaehig false true 8 = .ja := by
  decide

theorem wrlsrg_beschlussfaehig_ohne_vorsitz (n : Nat) : beschlussfaehig false false n = .nein := by
  simp [beschlussfaehig]

example : beschlussfaehig false false 20 = .nein := by decide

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

theorem beschluss_mehrheit (j n : Nat) (v : Bool) :
    (n < j → beschluss j n v = .angenommen) ∧ (j < n → beschluss j n v = .abgelehnt) := by
  refine ⟨fun h => by simp [beschluss, h], fun h => ?_⟩
  have h' : ¬ n < j := by omega
  simp [beschluss, h, h']

example : beschluss 4 3 false = .angenommen ∧ beschluss 3 4 true = .abgelehnt := by decide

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

/-- Außerhalb der Angelegenheiten des § 1 Abs 2 ist die geheime Abstimmung nicht zwingend. -/
theorem geheim_nicht_zwingend_ohne_personal (n : Nat) : geheimAbstimmung false n = false := by
  simp [geheimAbstimmung]

/-- Rechnerisch letzter Tag der Einberufung einer außerordentlichen Sitzung (§ 5 Abs 4): der vierzehnte Tag nach dem Anlass.
    Der Tag des Anlasses zählt nicht mit (Lesart). @key 20000302/p5/abs4 -/
def einberufungsFrist (anlass : Datum) : Datum :=
  anlass.plusTage 14

/-- Einberufung nach § 5 Abs 4: rechtzeitig bis zum vierzehnten Tag, verspätet danach. Fällt dieser Tag auf einen freien Tag, ist
    die Zeit bis zum nächsten Werktag `offen`, weil das Gesetz die Verschiebung nicht regelt. Ein Tag vor dem Anlass ist keine
    Einberufung aus diesem Anlass: `offen`. @key 20000302/p5/abs4
    @nicht-modelliert 20000302/p5/abs1: Teilnahme an den Sitzungen, keine Frist und keine Rechtsfolge im Modell
    @nicht-modelliert 20000302/p5/abs2: Beiziehung sachkundiger Personen, Befugnis ohne Rechnung
    @nicht-modelliert 20000302/p5/abs3: Einladung und Tagesordnung, keine Frist im Gesetz -/
def einberufungRechtzeitig (anlass einberufung : Datum) : Wertung :=
  if Datum.lt einberufung anlass then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (einberufungsFrist anlass) einberufung

theorem einberufung_am_vierzehnten_tag : einberufungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩ = .ja := by decide +kernel

theorem einberufung_am_fuenfzehnten_tag : einberufungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ = .nein := by decide +kernel

/-- Der vierzehnte Tag ist ein Samstag (19. Dezember 2026): am Montag `offen`, am Dienstag verspätet. -/
theorem einberufung_ende_am_samstag : einberufungRechtzeitig ⟨2026, 12, 5⟩ ⟨2026, 12, 21⟩ = .offen ∧
    einberufungRechtzeitig ⟨2026, 12, 5⟩ ⟨2026, 12, 22⟩ = .nein := by decide +kernel

example : einberufungRechtzeitig ⟨2026, 12, 5⟩ ⟨2026, 12, 4⟩ = .offen := by decide +kernel

/-- Fiktive Genehmigung der Geschäftsordnung (§ 9 Abs 2): gilt als genehmigt, wenn sie nicht innerhalb von drei Monaten ab Einlangen
    untersagt wird. Die Frist endet mit dem gleichnamigen Tag des dritten Monats danach (Lesart; fehlt er, der Monatsletzte). Ob ein
    freier Tag das Ende verschiebt, regelt das Gesetz nicht: zwischen beiden Enden `offen`. `untersagt` (Eingabe): ob innerhalb
    der Frist untersagt wurde. Solange die Frist läuft, ist die Antwort `offen`. `.nein` heißt: die Fiktion tritt nicht ein.
    @key 20000302/p9/abs2
    @nicht-modelliert 20000302/p9/abs1: Inhalt der Geschäftsordnung, Organisation ohne Rechnung
    @nicht-modelliert 20000302/p9/abs3: Untersagung wegen Widerspruchs zu Gesetzen ist eine Wertung, als Eingabe nicht modelliert -/
def geschaeftsordnungFiktiv (einlangen heute : Datum) (untersagt : Wertung) : Wertung :=
  match untersagt with
  | .ja => .nein
  | .nein => if Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate 3) heute = .nein then .ja else .offen
  | .offen => .offen

/-- Ende an einem Freitag (10. April 2026): ab dem nächsten Tag genehmigt. -/
theorem geschaeftsordnung_ende_freitag : geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 10⟩ .nein = .offen ∧
    geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ .nein = .ja := by decide +kernel

/-- Monatsletzter: Einlangen am 30. November, das Ende ist Sonntag, der 28. Februar 2027: am 1. März noch `offen`. -/
theorem geschaeftsordnung_ende_sonntag : geschaeftsordnungFiktiv ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ .nein = .offen ∧
    geschaeftsordnungFiktiv ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ .nein = .ja := by decide +kernel

example : geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ .ja = .nein := by decide +kernel

example : geschaeftsordnungFiktiv ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ .offen = .offen := by decide +kernel

end AustrianLawLean.WrLSRG.Landessanitaetsrat
