import AustrianLawLean.EO.Haft360

/-!
# Haft des Gegners der gefährdeten Partei (§ 386 EO)

Wann der Gegner zur Sicherung seiner Person verhaftet werden darf, wer ausgenommen ist, wo die Haft vollzogen werden kann und wer die Kosten trägt. Zulässigkeit und Vollzug folgen den §§ 360 bis 366 (`Haft360`).

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 386 (`NOR40233906`).

Zitierte Normen außerhalb der Fassung: EO §§ 360 (`NOR40234173`) bis 366 (`NOR40233881`) (über `Haft360.verhaftung360`, `Haft360.bedingung366`), § 48 (`NOR40233560`, über `Vermoegensverzeichnis47.verhaftung48`), § 379 (`NOR40233891`, in der Spannung).

Zitate:
* **§ 386 EO:**
  * § 386 Abs 1 Satz 1: „Zum Zwecke der Sicherung der Person des Gegners der gefährdeten Partei darf nur die Verhaftung und Anhaltung stattfinden.“
  * § 386 Abs 1 Satz 2: „Die Verhaftung darf nur angeordnet werden, wenn der Gegner der gefährdeten Partei flüchtig oder der Flucht verdächtig und zugleich die Besorgnis begründet ist, dass durch seine Flucht die Verwirklichung des Rechtes der gefährdeten Partei vereitelt würde.“
  * § 386 Abs 2 Satz 1: „In Bezug auf die Zulässigkeit der Anhaltung in Haft und die Vollziehung dieser Haft gelten die Vorschriften der §§ 360 bis 366 mit der Abweichung:“
  * § 386 Abs 2 Z 1: „dass gegen eine in aktiver Dienstleistung begriffene Person der bewaffneten Macht oder der Bundespolizei als einstweilige Vorkehrung weder Haft angeordnet, noch vollzogen werden darf,“
  * § 386 Abs 2 Z 2: „dass die Haft wegen Fluchtverdachts auf Ansuchen des Verhafteten, sofern der Zweck der einstweiligen Verfügung hiedurch nicht vereitelt oder gefährdet wird, durch Anhaltung des Verhafteten in seiner Wohnung oder an einem anderen nicht öffentlichen Orte vollzogen werden kann.“
  * § 386 Abs 3 Satz 1: „Die Kosten einer solchen, nicht im öffentlichen Haftlokal zu vollziehenden Haft und insbesondere die mit der entsprechenden Überwachung des Verhafteten verbundenen Kosten hat dieser selbst zu tragen.“
  * § 386 Abs 3 Satz 2: „§ 366 ist auf diese Kosten insoweit anzuwenden, als bei nicht rechtzeitigem Erlag der Kosten der Verhaftete in die Haftanstalt zu bringen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text: § 386 (2 Treffer, beide gelesen). Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: keine.

* § 386, OGH **RS0004677** (`ECLI:AT:OGH0002:1981:RS0004677`, 6Ob634/81 (6Ob635/81); 1981-05-27): »Wenn die Voraussetzungen für den geltend gemachten Provisorialanspruch gegeben sind, geht auch das Rechtsschutzbedürfnis nicht deshalb verloren, weil gleichzeitig über den auch klageweise geltend gemachten Unterhaltsanspruch die letztinstanzliche Sachentscheidung gefällt wird. Nicht zuletzt die Möglichkeit einer auf Grund der erstinstanzlichen einstweiligen Verfügung bereits vollzogenen und noch aufrechten Exekution begründete ein aufrechtes rechtliches Interesse an einer sachlichen Erledigung des Rechtsmittels gegen die den Provisorialantrag abweisende Rekursentscheidung.« Einordnung: Zum Rechtsschutzbedürfnis bei Unterhalt; nicht modelliert.
* § 386, OGH **RS0005560** (`ECLI:AT:OGH0002:1926:RS0005560`, 1Ob244/26; 1926-03-23): »Haft ist kein Sicherungsmittel für Geldforderungen.« Einordnung: Zu Abs 1: Haft sichert keine Geldforderung (`anordnung386Nach`, Spannung). Der Rechtssatz ist von 1926.

## Spannungen

### Keine Haft für Geldforderungen
**Art:** Einschränkung

**Wortlaut:** § 386 Abs 1 Satz 2 EO (`NOR40233906`): „Die Verhaftung darf nur angeordnet werden, wenn der Gegner der gefährdeten Partei flüchtig oder der Flucht verdächtig und zugleich die Besorgnis begründet ist, dass durch seine Flucht die Verwirklichung des Rechtes der gefährdeten Partei vereitelt würde.“

**Rechtsprechung:** OGH RS0005560, 1Ob244/26, 1926-03-23: »Haft ist kein Sicherungsmittel für Geldforderungen.«

**Modell:** `anordnung386Nach` gibt nach dem Wortlaut bei erfüllten Voraussetzungen auch für Geldforderungen ‚nicht geregelt‘, nach der Rechtsprechung ‚ausgeschlossen‘; `anordnung386` dann ‚offen‘ (`anordnung386_geld`). Der Rechtssatz ist 1926 zu einer früheren Fassung ergangen; § 379 Abs 3 nennt die Haft nicht unter den Mitteln für Geldforderungen (`Geldsicherung379.Mittel379`), was zu ihm passt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚wegen Fluchtverdachts‘ (Abs 2 Z 2):** Die Ausnahme erfasst nach dem Wortlaut nicht die Haft wegen Flucht; gerechnet wird sie nur bei Fluchtverdacht (`ort386`).

## Befunde

* **§ 386 Abs 2 Z 1 (`anordnung386_dienst`):** Gegen aktive Angehörige des Bundesheeres oder der Bundespolizei ist Haft bei allen anderen Umständen ausgeschlossen.
* **§ 386 Abs 1 (`anordnung386_ohne_vereitelung`):** Ohne begründete Besorgnis der Vereitelung ist sie ebenfalls ausgeschlossen, auch bei Flucht.

**Annahmen:**

* **Übergangsrecht:** Der Antrag auf die einstweilige Verfügung ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 7 EO, `Uebergang502`). Für ältere Anträge gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: ‚darf nur … wenn‘ = notwendig (erfüllt: ‚nicht geregelt‘); ‚darf nur die Verhaftung und Anhaltung stattfinden‘ = andere Mittel ausgeschlossen; ‚weder … noch‘ = Verbot; ‚kann vollzogen werden‘ = Befugnis (ohne ihre Voraussetzungen gilt § 360 Abs 1: nur im Haftlokal); ‚hat selbst zu tragen‘ = Pflicht.
* Flucht, Fluchtverdacht, Besorgnis, Gefährdung des Zwecks sind Wertungen; Dienststand, Ansuchen, Ort und rechtzeitiger Erlag Tatsachen.

## Mutationstest

`tools/mutiere.py` (22. Dezember 2026): 22 Mutanten, 21 gültig, 18 getötet, 3 überlebt, 1 ungültig. Die Überlebenden sind gleichwertig: zwei vertauschen die Argumente symmetrischer Verknüpfungen (`Wertung.und` in `anordnung386Nach`, `besondererFall` und `geeignet` im Aufruf von `verhaftung360`, die § 24 mit `Wertung.und` verbindet), einer negiert die Geldforderung in der Wortlautsicht von `anordnung386`, die sie nicht liest. Handmutanten (3 von 3 getötet) für `mittel386` (ohne gültigen Werkzeugmutanten) und den Ausschluss in `vollzug386`.

## Nicht modelliert

* Die Haftdauer und Entlassung (§ 361, `Haft360.entlassung361`), die Anzeige an die Dienststelle und die Vorkehrungen (§§ 362, 363, `Haft360.anzeige362`), Aufhebung bei Gesundheitsgefahr (§ 365, `Haft360.aufhebung365`), die Kostenhöhe und die Überwachung: Sie gelten über Abs 2 und werden in `Haft360` gerechnet, hier nicht neu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 386 EO, OGH RS0005560 | `anordnung386_dienst`, `anordnung386_ohne_vereitelung`, `ort386_beispiele`

namespace AustrianLawLean.EO.Haft386

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b Gerichte)
open AustrianLawLean.EO.Haft360 (Haftbefehl360 Stellvertretung362 verhaftung360 musterHaftbefehl360 bedingung366 Bedingung366)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Bediensteter24)

/-! ## Sicherung der Person (§ 386 Abs 1) -/

/-- Das Mittel zur Sicherung der Person des Gegners. -/
inductive Personenmittel386 where
  /-- Verhaftung und Anhaltung. -/
  | verhaftungAnhaltung
  /-- Ein anderes Mittel. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 386 Abs 1 Satz 1:** Darf dieses Mittel zur Sicherung der Person eingesetzt werden? ‚nur die Verhaftung und Anhaltung‘: andere sind ‚ausgeschlossen‘; für diese sagt Satz 1 nicht mehr (‚nicht geregelt‘, Voraussetzungen in Satz 2).
    * @key 10001700/p386/abs1/satz1 -/
def mittel386 : Personenmittel386 → Ausgang
  | .verhaftungAnhaltung => .nichtGeregelt
  | .anderes => .ausgeschlossen

/-- Der Dienststand des Gegners im Sinn des Abs 2 Z 1. -/
inductive Dienst386 where
  /-- In aktiver Dienstleistung bei der bewaffneten Macht. -/
  | bewaffneteMachtAktiv
  /-- In aktiver Dienstleistung bei der Bundespolizei. -/
  | bundespolizeiAktiv
  /-- Alle anderen, auch Angehörige außer Dienst. -/
  | andere
  deriving DecidableEq, Repr

/-- Greift das Haftverbot der Z 1?
    * @key 10001700/p386/abs2/z1 -/
def ausgenommen386 : Dienst386 → Bool
  | .andere => false
  | _ => true

/-- **§ 386 Abs 1 Satz 2 und Abs 2 Z 1 (je Sicht):** Darf die Verhaftung angeordnet werden? Gegen aktive Angehörige der Z 1 ‚ausgeschlossen‘; nach der **Rechtsprechung** nicht zur Sicherung einer Geldforderung (OGH RS0005560). Sonst ‚nur‘, wenn er flüchtig oder fluchtverdächtig und zugleich die Vereitelung zu besorgen ist (notwendige Bedingung).
    * @key 10001700/p386/abs1/satz2
    * @key 10001700/p386/abs2/z1 -/
def anordnung386Nach (s : Sicht5b) (geldforderung : Bool) (d : Dienst386) (fluechtig fluchtverdacht besorgnis : Wertung) : Ausgang :=
  if ausgenommen386 d then .ausgeschlossen
  else if s = .rechtsprechung && geldforderung then .ausgeschlossen
  else notwendigeBedingung (Wertung.und (Wertung.oder fluechtig fluchtverdacht) besorgnis)

/-- **§ 386 Abs 1 Satz 2 und Abs 2 Z 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst ‚offen‘.
    * @key 10001700/p386/abs1/satz2 -/
def anordnung386 (geldforderung : Bool) (d : Dienst386) (fluechtig fluchtverdacht besorgnis : Wertung) : Ausgang :=
  beide5b (anordnung386Nach .wortlaut geldforderung d fluechtig fluchtverdacht besorgnis)
    (anordnung386Nach .rechtsprechung geldforderung d fluechtig fluchtverdacht besorgnis)

/-! ## Vollzug (§ 386 Abs 2) -/

/-- **§ 386 Abs 2 Satz 1 und Z 1:** Darf diese Person den Gegner an diesem Tag verhaften? Nach den §§ 360 bis 366 (`verhaftung360`), gegen aktive Angehörige nach Z 1 ‚ausgeschlossen‘.
    * @key 10001700/p386/abs2/satz1
    * @key 10001700/p386/abs2/z1 -/
def vollzug386 (d : Dienst386) (g : Gerichte) (haftbefehl : Option Haftbefehl360) (tag : KalenderTag) (stellvertretung : Stellvertretung362)
    (gesundheitGefaehrdet : Wertung) (b : Bediensteter24) (besondererFall geeignet : Wertung) : Ausgang :=
  if ausgenommen386 d then .ausgeschlossen
  else verhaftung360 g haftbefehl tag stellvertretung gesundheitGefaehrdet b besondererFall geeignet

/-- Wo die Haft vollzogen werden soll. -/
inductive Ort386 where
  /-- Das öffentliche Haftlokal (§ 360 Abs 1). -/
  | haftlokal
  /-- Die Wohnung des Verhafteten. -/
  | wohnung
  /-- Ein anderer nicht öffentlicher Ort. -/
  | nichtOeffentlich
  /-- Ein anderer öffentlicher Ort. -/
  | andererOeffentlich
  deriving DecidableEq, Repr

/-- Ist der Ort kein öffentliches Haftlokal, sondern Wohnung oder nicht öffentlicher Ort?
    * @key 10001700/p386/abs2/z2 -/
def privat386 : Ort386 → Bool
  | .wohnung | .nichtOeffentlich => true
  | _ => false

/-- **§ 386 Abs 2 Z 2 (Befugnis):** Kann die Haft an diesem Ort vollzogen werden? Im Haftlokal ja (§ 360 Abs 1), an einem anderen öffentlichen Ort nicht. In der Wohnung oder an einem nicht öffentlichen Ort nur wegen Fluchtverdachts, auf Ansuchen und wenn der Zweck nicht vereitelt oder gefährdet wird (Wertung).
    * @key 10001700/p386/abs2/z2 -/
def ort386 (o : Ort386) (wegenFluchtverdachts ansuchen : Bool) (zweckGefaehrdet : Wertung) : Ausgang :=
  match o with
  | .haftlokal => .besteht
  | .andererOeffentlich => .ausgeschlossen
  | _ =>
    if !wegenFluchtverdachts || !ansuchen then .ausgeschlossen
    else match zweckGefaehrdet with
      | .nein => .besteht
      | .ja => .ausgeschlossen
      | .offen => .offen

/-! ## Kosten (§ 386 Abs 3) -/

/-- **§ 386 Abs 3 Satz 1 (Pflicht):** Trägt der Verhaftete die Kosten der Haft und der Überwachung selbst? Bei der Haft in der Wohnung oder an einem nicht öffentlichen Ort; sonst sagt Satz 1 nichts.
    * @key 10001700/p386/abs3/satz1 -/
def kosten386 (o : Ort386) : Ausgang := if privat386 o then .besteht else .nichtGeregelt

/-- **§ 386 Abs 3 Satz 2 mit § 366 (Pflicht):** Ist der Verhaftete in die Haftanstalt zu bringen? Bei nicht öffentlichem Vollzug, wenn die Kosten nicht rechtzeitig erlegt sind. Im Übrigen ist § 366 nicht angewandt: Der Vollzug selbst hängt nicht vom Vorschuss ab (`bedingung366`).
    * @key 10001700/p386/abs3/satz2 -/
def verbringung386 (o : Ort386) (rechtzeitigErlegt : Bool) : Ausgang :=
  if privat386 o && !rechtzeitigErlegt then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 386 Abs 1 Satz 1 (Beispiele):** Andere Mittel ausgeschlossen. -/
theorem mittel386_beispiele :
    mittel386 .verhaftungAnhaltung = .nichtGeregelt ∧ mittel386 .anderes = .ausgeschlossen := by decide

/-- **§ 386 Abs 2 Z 1 (für alle Umstände und Sichten):** Aktive Angehörige werden nicht verhaftet. -/
theorem anordnung386_dienst (s : Sicht5b) (g : Bool) (a b c : Wertung) :
    anordnung386Nach s g .bewaffneteMachtAktiv a b c = .ausgeschlossen ∧
    anordnung386Nach s g .bundespolizeiAktiv a b c = .ausgeschlossen := by
  simp [anordnung386Nach, ausgenommen386]

/-- **§ 386 Abs 1 Satz 2 (für alle Flucht-Werte):** Ohne Besorgnis der Vereitelung keine Haft. -/
theorem anordnung386_ohne_vereitelung (s : Sicht5b) (g : Bool) (a b : Wertung) :
    anordnung386Nach s g .andere a b .nein = .ausgeschlossen := by
  cases s <;> cases g <;> cases a <;> cases b <;> decide

/-- **§ 386 Abs 1 Satz 2 (Beispiele):** Flucht oder Fluchtverdacht genügt neben der Besorgnis: erfüllt ist nicht mehr geregelt; ohne beides ausgeschlossen; offene Umstände offen. -/
theorem anordnung386_beispiele :
    anordnung386 false .andere .ja .nein .ja = .nichtGeregelt ∧ anordnung386 false .andere .nein .ja .ja = .nichtGeregelt ∧
    anordnung386 false .andere .nein .nein .ja = .ausgeschlossen ∧ anordnung386 false .andere .offen .nein .ja = .offen ∧
    anordnung386 false .andere .ja .nein .offen = .offen := by decide

/-- **§ 386 Abs 1 mit RS0005560:** Bei einer Geldforderung liegen die Sichten auseinander. -/
theorem anordnung386_geld :
    anordnung386Nach .wortlaut true .andere .ja .nein .ja = .nichtGeregelt ∧
    anordnung386Nach .rechtsprechung true .andere .ja .nein .ja = .ausgeschlossen ∧
    anordnung386 true .andere .ja .nein .ja = .offen ∧ anordnung386 true .andere .nein .nein .ja = .ausgeschlossen := by decide

/-- **§ 386 Abs 2 (Vollzug, Beispiele):** Mit Haftbefehl wie nach § 360; gegen aktive Angehörige nicht; ohne Haftbefehl sagt § 360 nichts. -/
theorem vollzug386_beispiele :
    vollzug386 .andere ⟨1, 2⟩ (some musterHaftbefehl360) (kt 2026 12 9) ⟨.nein, .nein⟩ .nein .gerichtsvollzieher .nein .nein = .besteht ∧
    vollzug386 .bundespolizeiAktiv ⟨1, 2⟩ (some musterHaftbefehl360) (kt 2026 12 9) ⟨.nein, .nein⟩ .nein .gerichtsvollzieher .nein .nein = .ausgeschlossen ∧
    vollzug386 .andere ⟨1, 2⟩ (some musterHaftbefehl360) (kt 2026 12 9) ⟨.nein, .nein⟩ .ja .gerichtsvollzieher .nein .nein = .ausgeschlossen := by decide

/-- **§ 386 Abs 2 Z 2 (Beispiele):** Wohnung und nicht öffentlicher Ort nur bei Fluchtverdacht, Ansuchen und ungefährdetem Zweck. -/
theorem ort386_beispiele :
    ort386 .haftlokal false false .ja = .besteht ∧ ort386 .andererOeffentlich true true .nein = .ausgeschlossen ∧
    ort386 .wohnung true true .nein = .besteht ∧ ort386 .nichtOeffentlich true true .nein = .besteht ∧
    ort386 .wohnung false true .nein = .ausgeschlossen ∧ ort386 .wohnung true false .nein = .ausgeschlossen ∧
    ort386 .wohnung true true .ja = .ausgeschlossen ∧ ort386 .wohnung true true .offen = .offen := by decide

/-- **§ 386 Abs 3 (Beispiele):** Kosten und Verbringung nur beim privaten Vollzugsort; bei rechtzeitigem Erlag keine Verbringung; der Vollzug hängt nach § 366 nicht vom Vorschuss ab. -/
theorem kosten386_beispiele :
    kosten386 .wohnung = .besteht ∧ kosten386 .nichtOeffentlich = .besteht ∧ kosten386 .haftlokal = .nichtGeregelt ∧
    kosten386 .andererOeffentlich = .nichtGeregelt ∧
    verbringung386 .wohnung false = .besteht ∧ verbringung386 .wohnung true = .nichtGeregelt ∧
    verbringung386 .haftlokal false = .nichtGeregelt ∧ verbringung386 .nichtOeffentlich false = .besteht ∧
    bedingung366 .kostenvorschuss = .ausgeschlossen := by decide

end AustrianLawLean.EO.Haft386
