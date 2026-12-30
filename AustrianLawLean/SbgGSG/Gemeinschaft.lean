import AustrianLawLean.SbgGSG.Bringungsrecht

/-!
# Salzburger Güter- und Seilwegegesetz 1970 (S.GSG): Bringungsgemeinschaft und Beiträge (§§ 13 bis 16, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Güter- und Seilwegegesetz 1970, Gesetzesnummer `10000188` (Stand der Texte: 30. Dezember 2026): § 13
(`LSB40016603`), § 14 (`LSB40016604`), § 16 (`LSB40016605`), alle ab 1. Dezember 2014; § 15 (`LSB12002215`) und § 20 (`LSB12002220`),
ab 2. April 1970. § 16 Abs 1 steht gleich in der Vorfassung `LSB12002216` (28. September 1971 bis 30. November 2014).

## Geltungsbeginn

Für die Fassungen ab 1. Dezember 2014 gibt das Modell vor diesem Tag `offen`; §§ 15 und 20 stehen seit dem 2. April 1970 unverändert im
RIS, davor sind sie `offen`. § 16 Abs 1 gilt seit dem 28. September 1971 (`beitragErloschen`).

## Zitate (wörtlich, RIS)

* **§ 13 Abs 1:** „zugunsten mehrerer Grundstücke von mindestens drei verschiedenen Eigentümern gemeinsam begründet, so bilden die Eigentümer dieser Grundstücke eine Bringungsgemeinschaft“
* **§ 14 Abs 4 Satz 1:** „kann die Bringungsgemeinschaft von diesem einen Beitrag zu den Errichtungskosten der Bringungsanlage verlangen“
* **§ 16 Abs 1 Satz 2:** „erlischt die Verpflichtung zur Leistung von Beiträgen, die nach der Dauer der Mitgliedschaft fällig werden“
* **§ 16 Abs 2 Satz 4:** „Wird ihm nicht im vollen Umfang entsprochen, ist der Einspruch an die Agrarbehörde weiterzuleiten“
* **§ 20 Abs 3 Satz 2:** „Solche Erklärungen und Vergleiche können nur mit Zustimmung der Agrarbehörde widerrufen werden.“

## Rechtsprechung

* **VwGH 24.07.2025, Ra 2024/07/0161** (ECLI:AT:VWGH:2025:RA2024070161.L00), Rz 23 und 24: In einem Kärntner Fall geben die Gründe zu § 13 Abs 3 S.GSG in der Fassung
  LGBl Nr 23/1989 die frühere Rechtsprechung wieder: »§ 13 Abs. 3 GSG 1970 stellt eine restriktiv zu interpretierende Ausnahmebestimmung von der engen Zweckbindung der Regelungen des GSG 1970 dar« und die zwangsweise
  Einbeziehung ist ein Eigentumseingriff, »der nur zulässig ist, wenn er im öffentlichen Interesse gelegen ist«.
* **VwGH 12.01.2022, Ra 2020/07/0060** (ECLI:AT:VWGH:2022:RA2020070060.L00), Rz 10: Wer vor der Agrarbehörde erklärt hat, der Neufestsetzung
  der Anteile zuzustimmen, konnte keine Gründe dagegen mehr geltend machen (§ 20 Abs 3).

Zu §§ 14 Abs 4, 15 und 16 wurde keine Entscheidung gefunden (Abfragen wie in `AustrianLawLean.SbgGSG.Bringungsrecht`).

## Spannungen

### Zwangsweise Einbeziehung in die Bringungsgemeinschaft nur im öffentlichen Interesse
**Art:** Einschränkung

**Wortlaut:** § 13 Abs 3 S.GSG (`LSB40016603`): „Die Agrarbehörde hat auch die Eigentümer anderer als der im § 1 Abs 1 genannten Grundstücke in eine Bringungsgemeinschaft einzubeziehen, wenn“ (Antrag, Vorteil, überwiegender Vorteil)

**Rechtsprechung:** VwGH Ra 2024/07/0161, 24.07.2025, Rz 24, zu VwGH 95/07/0160 und zur Fassung LGBl Nr 23/1989: »der nur zulässig ist, wenn er im öffentlichen Interesse gelegen ist«

**Modell:** `einbeziehungPflicht` folgt dem Wortlaut; soll die Einbeziehung gegen den Willen des Eigentümers geschehen und steht das
öffentliche Interesse nicht fest, gibt es `offen` (Rechtsprechung zur früheren Fassung). Beispiel `beispiel_einbeziehung`.

## Lesarten

* § 13 Abs 1: Die Zahl der verschiedenen Eigentümer ist eine Eingabe; wie Miteigentümer eines Grundstücks zählen, sagt der Text nicht.
* § 16 Abs 1: Ein Beitrag, der am Tag des Ausscheidens fällig wird, ist weder eindeutig während noch nach der Mitgliedschaft fällig: `offen`.

## Nicht modelliert

* § 13 Abs 2, 4 und 6 (Feststellung durch Bescheid, Rechtspersönlichkeit, Vereinigung).
* § 14 Abs 1 bis 3 (Inhalt des Bescheids, Anteilsverhältnis, Änderung): Wertung und Genehmigung.
* § 16 Abs 2 Satz 4 (Weiterleitung eines nicht voll erledigten Einspruchs an die Agrarbehörde: hängt allein an dieser Tatsache) und
  Abs 3 (Eintreibung nach dem VVG).
* § 17 (Aufsicht, Sachwalter), § 18, § 18a (Zuständigkeit, Senate), § 19 (Betretungsrecht), § 21 (Grundbuch).
* § 20 Abs 1 und 2 (Rechtsnachfolge im Verfahren) und Abs 3 Satz 1 (keine weitere Genehmigung).

## Stellen ohne eigene Rechnung

@nicht-modelliert p13/abs2: Feststellung durch Bescheid
@nicht-modelliert p13/abs3/satz2: Parteien
@nicht-modelliert p13/abs4/satz1-2: Rechtspersönlichkeit und Aufgaben
@nicht-modelliert p13/abs6/satz1-2: Vereinigung im Ermessen
@nicht-modelliert p14/abs1/satz1-2: Inhalt des Bescheids
@nicht-modelliert p14/abs1/z1-6: Mindestinhalte der Satzung
@nicht-modelliert p14/abs2: Bemessung des Anteilsverhältnisses, Wertung
@nicht-modelliert p14/abs3/satz1-5: Änderung der Anteile, Beschluss und Genehmigung
@nicht-modelliert p14/abs4/satz2: Bestimmung des Beitrags durch die Behörde
@nicht-modelliert p15/abs1: Mitgliedschaft folgt dem Eigentum, keine weitere Rechnung
@nicht-modelliert p16/abs1/satz1: Leistungspflicht aus der Mitgliedschaft ohne Zahlen
@nicht-modelliert p16/abs3: Vollstreckung nach dem VVG
@nicht-modelliert p20/abs1: Eintritt des Erwerbers in das Verfahren
@nicht-modelliert p20/abs2: Bindung der Rechtsnachfolger
@nicht-modelliert p20/abs3/satz1: keine weitere Genehmigung nötig

-/

-- Modultabelle: §§ 13, 14 Abs 4, 15 Abs 2, 16, 20 Abs 3 S.GSG (Bringungsgemeinschaft, Beiträge, Mitgliedschaft) | `bildetGemeinschaft`, `beitragErloschen`, `mitgliedschaftErloschen`

namespace AustrianLawLean.SbgGSG.Gemeinschaft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)
open AustrianLawLean.SbgGSG.Bringungsrecht (abFassung inFassung)

/-! ## § 13: Bildung und Auflösung -/

/-- § 13 Abs 1: Die Eigentümer bilden eine Bringungsgemeinschaft, wenn das gemeinsam begründete Recht die Errichtung einer Anlage oder die
    Benützung einer fremden Anlage umfasst (§ 1 Abs 2 Z 1 oder 2) und mehrere Grundstücke von mindestens drei verschiedenen Eigentümern
    begünstigt. `none` bei unmöglichen Zahlen (gemeinsames Recht ohne Grundstück oder ohne Eigentümer).

@key p13/abs1 -/
def bildetGemeinschaft (stichtag : Datum) (anlageOderFremdnutzung gemeinsamBegruendet : Wertung) (grundstuecke eigentuemer : Nat) :
    Option Wertung :=
  if grundstuecke == 0 || eigentuemer == 0 then none
  else some (abFassung stichtag (und anlageOderFremdnutzung (und gemeinsamBegruendet
    (if 2 ≤ grundstuecke ∧ 3 ≤ eigentuemer then .ja else .nein))))

/-- Zwei Eigentümer genügen nie, auch nicht bei vielen Grundstücken. -/
theorem zwei_eigentuemer_nie (stichtag : Datum) (a g : Wertung) (h : inFassung stichtag = .ja) (n : Nat) :
    bildetGemeinschaft stichtag a g (n + 1) 2 ≠ some .ja := by
  unfold bildetGemeinschaft abFassung
  rw [h]
  cases a <;> cases g <;> simp [und]

theorem beispiel_gemeinschaft :
    bildetGemeinschaft ⟨2026, 6, 1⟩ .ja .ja 2 3 = some .ja ∧ bildetGemeinschaft ⟨2026, 6, 1⟩ .ja .ja 3 2 = some .nein ∧
    bildetGemeinschaft ⟨2026, 6, 1⟩ .ja .ja 1 3 = some .nein ∧ bildetGemeinschaft ⟨2026, 6, 1⟩ .nein .ja 5 5 = some .nein ∧
    bildetGemeinschaft ⟨2026, 6, 1⟩ .ja .ja 0 3 = none ∧ bildetGemeinschaft ⟨2014, 11, 30⟩ .ja .ja 3 3 = some .offen := by
  decide

/-- § 13 Abs 5: Aufzulösen ist, wenn die Voraussetzungen des Abs 1 weggefallen sind und die Gemeinschaft ihre Pflichten erfüllt hat.

@key p13/abs5 -/
def aufloesungPflicht (stichtag : Datum) (voraussetzungenWeg pflichtenErfuellt : Wertung) : Wertung :=
  abFassung stichtag (und voraussetzungenWeg pflichtenErfuellt)

theorem beispiel_aufloesung :
    aufloesungPflicht ⟨2026, 6, 1⟩ .ja .ja = .ja ∧ aufloesungPflicht ⟨2026, 6, 1⟩ .ja .nein = .nein := by
  decide

/-- § 13 Abs 3: Grundstücke anderer Eigentümer (nicht land- oder forstwirtschaftliche) sind einzubeziehen, wenn die Eigentümer oder die
    Gemeinschaft es beantragen, die Grundstücke andere als die land- oder forstwirtschaftlichen des § 1 Abs 1 sind (`andereGrundstuecke`), die Anlage ihnen zum Vorteil gereicht und dieser den Nachteil der Gemeinschaft überwiegt. `gegenWillen`: Der
    Eigentümer will nicht einbezogen werden; dann verlangt die Rechtsprechung zur früheren Fassung ein öffentliches Interesse (siehe
    Spannungen), ohne das das Ergebnis `offen` ist.

@key p13/abs3/satz1 -/
def einbeziehungPflicht (stichtag : Datum) (antrag andereGrundstuecke vorteil ueberwiegt gegenWillen oeffentlichesInteresse : Wertung) : Wertung :=
  abFassung stichtag
    (match und antrag (und andereGrundstuecke (und vorteil ueberwiegt)), oder (nicht gegenWillen) oeffentlichesInteresse with
     | .ja, .ja => .ja
     | .ja, _ => .offen
     | x, _ => x)

theorem beispiel_einbeziehung :
    einbeziehungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .ja .nein .nein = .ja ∧
    einbeziehungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .nein .nein .nein = .nein ∧
    einbeziehungPflicht ⟨2026, 6, 1⟩ .nein .ja .ja .ja .ja .nein = .nein ∧
    einbeziehungPflicht ⟨2026, 6, 1⟩ .ja .nein .ja .ja .nein .nein = .nein ∧
    einbeziehungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .ja .ja .nein = .offen ∧
    einbeziehungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .ja .ja .ja = .ja := by
  decide

/-! ## § 14 Abs 4 und § 16: Beiträge -/

/-- § 14 Abs 4 Satz 1: Die Gemeinschaft kann einen Beitrag zu den Errichtungskosten verlangen, wenn sich der Anteil eines Mitglieds erhöht oder
    ein Eigentümer nachträglich einbezogen wird. Die Höhe ist nicht geregelt (Übereinkommen, sonst Agrarbehörde).

@key p14/abs4/satz1 -/
def beitragVerlangbar (stichtag : Datum) (anteilErhoeht nachtraeglichEinbezogen : Wertung) : Wertung :=
  abFassung stichtag (oder anteilErhoeht nachtraeglichEinbezogen)

theorem sbggsg_beispiel_beitrag :
    beitragVerlangbar ⟨2026, 6, 1⟩ .ja .nein = .ja ∧ beitragVerlangbar ⟨2026, 6, 1⟩ .nein .ja = .ja ∧
    beitragVerlangbar ⟨2026, 6, 1⟩ .nein .nein = .nein := by
  decide

/-- § 16 Abs 1 Satz 2: Mit dem Ausscheiden oder der Auflösung (`ende`) erlischt die Pflicht zu Beiträgen, die nach der Dauer der Mitgliedschaft
    fällig werden. `ja` = erloschen; `nein` = aus diesem Satz nicht erloschen; am Tag des Endes `offen`.

@key p16/abs1/satz2 -/
def beitragErloschen (ende faellig : Datum) : Wertung :=
  if Datum.lt ende Bringungsrecht.seit1971 then .offen
  else if Datum.lt ende faellig then .ja
  else if Datum.lt faellig ende then .nein
  else .offen

/-- Ausscheiden am 30. Juni 2026: Ein am 1. Juli fälliger Beitrag ist erloschen, ein am 29. Juni fälliger nicht. -/
theorem beispiel_erloschen :
    beitragErloschen ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = .ja ∧ beitragErloschen ⟨2026, 6, 30⟩ ⟨2026, 6, 29⟩ = .nein ∧
    beitragErloschen ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = .offen ∧ beitragErloschen ⟨2014, 6, 30⟩ ⟨2014, 7, 1⟩ = .ja ∧
    beitragErloschen ⟨1971, 9, 27⟩ ⟨1971, 10, 1⟩ = .offen := by
  decide

/-! ## § 15 Abs 2 und § 20 Abs 3: Ende der Mitgliedschaft, Widerruf -/

/-- § 15 Abs 2: Die Mitgliedschaft erlischt durch Auflösung, durch Austritt mit Zustimmung der Gemeinschaft oder durch behördliche Verfügung
    auf Antrag (wenn die Voraussetzungen nicht mehr gegeben sind). Ein Austritt ohne Zustimmung beendet sie nicht.

@key p15/abs2 -/
def mitgliedschaftErloschen (stichtag : Datum) (aufgeloest austritt zustimmung verfuegung : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨1970, 4, 2⟩ then .offen
  else oder aufgeloest (oder (und austritt zustimmung) verfuegung)

theorem sbggsg_beispiel_mitgliedschaft :
    mitgliedschaftErloschen ⟨2026, 6, 1⟩ .nein .ja .nein .nein = .nein ∧
    mitgliedschaftErloschen ⟨2026, 6, 1⟩ .nein .ja .ja .nein = .ja ∧
    mitgliedschaftErloschen ⟨2026, 6, 1⟩ .ja .nein .nein .nein = .ja ∧
    mitgliedschaftErloschen ⟨2026, 6, 1⟩ .nein .nein .nein .ja = .ja := by
  decide

/-- § 20 Abs 3 mit VwGH Ra 2020/07/0060 (ECLI:AT:VWGH:2022:RA2020070060.L00), Rz 9 und 10: Hat ein Mitglied vor der Agrarbehörde erklärt, der
    Neufestsetzung der Anteile zuzustimmen (`erklaertZugestimmt`), stehen ihm materielle Gründe gegen die Neubeanteilung nicht offen, solange
    die Erklärung nicht mit Zustimmung der Behörde widerrufen ist. `ja` heißt: Diese Bindung hindert solche Einwendungen nicht. Für andere
    Erklärungen oder Verfahrensrügen ist das nicht entschieden (Übertragung wäre **Analogie**). -/
def erklaerungHindertEinwendungenNicht (stichtag : Datum) (erklaertZugestimmt wirksamWiderrufen : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨1970, 4, 2⟩ then .offen
  else oder (nicht erklaertZugestimmt) wirksamWiderrufen

/-- Wer zugestimmt und nicht wirksam widerrufen hat, kann keine Einwendungen mehr erheben (Lage in Ra 2020/07/0060). -/
theorem erklaerung_bindet (stichtag : Datum) (h : Datum.lt stichtag ⟨1970, 4, 2⟩ = false) :
    erklaerungHindertEinwendungenNicht stichtag .ja .nein = .nein ∧
    erklaerungHindertEinwendungenNicht stichtag .nein .nein = .ja ∧
    erklaerungHindertEinwendungenNicht stichtag .ja .ja = .ja := by
  simp [erklaerungHindertEinwendungenNicht, h, oder, nicht]

example : erklaerungHindertEinwendungenNicht ⟨2022, 1, 12⟩ .ja .nein = .nein :=
  (erklaerung_bindet ⟨2022, 1, 12⟩ (by decide)).1

/-- § 20 Abs 3 Satz 2 und 3: Erklärungen und Vergleiche im Verfahren können nur mit Zustimmung der Agrarbehörde widerrufen werden; diese darf nur
    erteilt werden, wenn der Zweck und das Ergebnis des Verfahrens nicht vereitelt oder gefährdet werden. `ja` = diese Sätze stehen nicht
    entgegen.

@key p20/abs3/satz2-3 -/
def widerrufHindertNicht (stichtag : Datum) (zustimmung gefaehrdet : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨1970, 4, 2⟩ then .offen
  else und zustimmung (nicht gefaehrdet)

theorem beispiel_widerruf :
    widerrufHindertNicht ⟨2026, 6, 1⟩ .ja .nein = .ja ∧ widerrufHindertNicht ⟨2026, 6, 1⟩ .nein .nein = .nein ∧
    widerrufHindertNicht ⟨2026, 6, 1⟩ .ja .ja = .nein := by
  decide

end AustrianLawLean.SbgGSG.Gemeinschaft
