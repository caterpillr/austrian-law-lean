import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zeiten und Bedingungen im Ausnahmenkatalog (ARG-Verordnung, § 1 und Anlage)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, Arbeitsruhegesetz-Verordnung (ARG-VO, Gesetzesnummer `10008556`):
§ 1 (`NOR40182332`), Anlage 1 (`NOR40272174`, in Geltung seit 18. Oktober 2025). Zum Vergleich gelesen: die Anlage in der
Fassung vom 16. April 2019 bis 17. Oktober 2025 (`NOR40213905`). BGBl. II Nr. 220/2025 hat genau drei Dinge geändert: neu
Abschnitt IX Z 58, Privatuniversitäten in XIV Z 4, neu XVI Z 24a.

Zitate:
* **§ 1 ARG-VO:**
  * § 1 Abs 1: „Während der Wochenend- und Feiertagsruhe dürfen Arbeitnehmer nur die in der Anlage angeführten Tätigkeiten während der jeweils angeführten Zeiträume ausüben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Rechtsprechung zur Verordnung steht in `ARGV.Grundregel`.

## Spannungen

* **Samstag vor dem Christbaumverkauf (`folgetag_und_christbaumzeit`):** XVII Z 4 lässt Sonntage vom 12. bis
  24. Dezember und die vorhergehenden Samstage zu. Liegt nur der Samstag oder nur der folgende Sonntag in dieser Zeit
  (2027 der 11. Dezember, 2022 der 24. Dezember), entscheidet der Wortlaut nicht.

## Befunde

* **Ränder gelten genau (`fenster_bis_ausgeschlossen`):** ‚Bis 18 Uhr‘ erfasst die Minute, die um 17.59 Uhr beginnt,
  nicht mehr die um 18.00 Uhr beginnende.
* **Samstag, der zugleich Feiertag ist (`samstag_feiertag_offen`):** Ein Zeitraum ‚an Samstagen‘ entscheidet dann nicht,
  ob er auch am Feiertag gilt.
* **Vor dem 16. April 2019 keine Antwort (`vor_2019_keine_antwort`):** Nur die Fassungen ab diesem Tag sind gelesen.

## Annahmen

* Eine Uhrzeit ist die Minute, die zu ihr beginnt, gezählt ab Mitternacht; ‚bis X Uhr‘ schließt die Minute ab X Uhr aus.
* Gerechnet wird an Samstagen, Sonntagen und Feiertagen (§ 7 Abs 2 ARG). Die Wochenendruhe beginnt meist erst am Samstag um
  13 Uhr und kann in den Montag reichen: Ob die Minute wirklich in der Ruhe liegt, prüft dieses Modul nicht.
* Wo der Text eine Zahl von Tagen nennt, gibt der Aufrufer an, der wievielte Tag im Zeitraum der fragliche ist.
* Ein ‚Festtag, vor dem ein Samstag liegt‘ meint den letzten Samstag davor (bei Allerheiligen die letzten zwei).

## Nicht modelliert

* Die Schulferien nach § 2 des Schulzeitgesetzes 1985 werden nicht gerechnet, sie sind eine Angabe des Aufrufers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 ARG-VO, Anlage (Zeiträume) | `fenster_bis_ausgeschlossen`, `samstag_feiertag_offen`, `vor_2019_keine_antwort`, `tagarten_raender`, `saison_raender`

set_option autoImplicit false

namespace AustrianLawLean.ARGV

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ARG.Feiertage (istFeiertag istSonntag osterTag)
open AustrianLawLean.AVG.Fristen (wtNr tagNr)

/-- Ist das Datum ein Samstag? -/
def istSamstag (d : Datum) : Bool := decide (wtNr d.toTag = 5)

/-- Ein Tag, an dem Wochenend- oder Feiertagsruhe in Frage kommt: Samstag, Sonntag oder Feiertag. -/
def ruhetagArgv (d : Datum) : Bool := istSamstag d || istSonntag d || istFeiertag d

/-- Ältester Tag, für den die Anlage gelesen ist. -/
def anlageGelesenAb : Datum := ⟨2019, 4, 16⟩

/-- Inkrafttreten der Änderungen durch BGBl. II Nr. 220/2025. -/
def novelle2025 : Datum := ⟨2025, 10, 18⟩

/-- Zweiter Sonntag im Mai (Muttertag), als Tageszahl. -/
def muttertag (j : Nat) : Nat :=
  let erster := tagNr j 5 1
  erster + (6 + 7 - wtNr erster) % 7 + 7

/-- Die vier Adventsonntage: der letzte liegt vom 18. bis 24. Dezember. -/
def adventsonntage (j : Nat) : List Nat :=
  let heiligabend := tagNr j 12 24
  let vierter := heiligabend - (wtNr heiligabend + 1) % 7
  [vierter - 21, vierter - 14, vierter - 7, vierter]

/-- Die Festtage der Blumenzeile mit der Zahl der Samstage davor. Als Neujahr zählt das des Folgejahres: Der Samstag
    davor liegt im Dezember. -/
def festtageBlumen (j : Nat) : List (Nat × Nat) :=
  [(tagNr j 2 14, 1), (osterTag j, 1), (muttertag j, 1), (osterTag j + 49, 1),
   (tagNr j 11 1, 2), (tagNr j 12 25, 1), (tagNr (j + 1) 1 1, 1)] ++
  (adventsonntage j).map (fun t => (t, 1))

/-- Liegt der Samstag `d` vor einem der Festtage (bei Allerheiligen: einer der zwei Samstage davor)? -/
def samstagVorFesttag (d : Datum) : Bool :=
  istSamstag d && (festtageBlumen d.jahr).any (fun f => decide (d.toTag < f.1 && f.1 ≤ d.toTag + 7 * f.2))

/-- Liegt der Tag zwischen 12. und 24. Dezember? -/
def christbaumZeit (monat tag : Nat) : Bool := monat == 12 && 12 ≤ tag && tag ≤ 24

/-- Welche Tage ein Zeitraum der Anlage meint. -/
inductive Tagart where
  /-- Jeder Tag der Ruhe. -/
  | jeder
  /-- ‚an Samstagen‘. -/
  | samstag
  /-- ‚an Sonntagen‘. -/
  | sonntag
  /-- Samstag oder Sonntag (‚Wochenenden‘). -/
  | wochenende
  /-- Sonntag oder Feiertag. -/
  | sonnFeiertag
  /-- Feiertag. -/
  | feiertag
  /-- Samstag, Sonntag oder Feiertag. -/
  | wochenendeOderFeiertag
  /-- Feiertag von Montag bis Freitag außer 1. Jänner und 25. Dezember (XVI Z 24). -/
  | werktagsFeiertag
  /-- Feiertag, der auf Dienstag, Mittwoch oder Donnerstag fällt (VI Z 6 lit a). -/
  | feiertagDiBisDo
  /-- Sonn- oder Feiertag, dem ein Werktag folgt (VIII Z 10 lit b). -/
  | sonnFeiertagVorWerktag
  /-- Samstag vor einem der Festtage der Blumenzeile (I Z 2 lit c). -/
  | festSamstag
  /-- Sonntag in der Zeit vom 12. bis 24. Dezember (XVII Z 4). -/
  | christbaumSonntag
  /-- Samstag vor einem solchen Sonntag (XVII Z 4). -/
  | christbaumSamstag
  /-- Samstag vor einem Feiertag, der auf einen Montag fällt (XI Z 9 lit a). -/
  | samstagVorMontagsfeiertag
  /-- Erster Tag zweier aufeinanderfolgender Feiertage (XI Z 9 lit b). -/
  | ersterDoppelfeiertag
  /-- Wäschereien für den Gesundheitsdienst (XV Z 5). -/
  | waescherei
  /-- 1. oder 6. Jänner (XVI Z 18). -/
  | jahresabschlussTag
  deriving DecidableEq, Repr

/-- Samstag, der kein Feiertag ist: `ja`. Samstag, der Feiertag ist: `offen`. -/
def samstagWert (d : Datum) : Wertung :=
  if istSamstag d then (if istFeiertag d then .offen else .ja) else .nein

/-- XV Z 5: Christi Himmelfahrt und Fronleichnam; 15. August, 26. Oktober und 8. Dezember am Donnerstag; vom 25. und
    26. Dezember der eine Tag, wenn die beiden an einen Sonntag anschließen. Welcher, sagt der Text nicht (`offen`). -/
def waeschereiTag (d : Datum) : Wertung :=
  if decide (d.toTag = osterTag d.jahr + 39 ∨ d.toTag = osterTag d.jahr + 60) then .ja
  else if (d.monat == 8 && d.tag == 15 || d.monat == 10 && d.tag == 26 || d.monat == 12 && d.tag == 8)
      && decide (wtNr d.toTag = 3) then .ja
  else if d.monat == 12 && (d.tag == 25 || d.tag == 26)
      && decide (wtNr (tagNr d.jahr 12 25) = 0 ∨ wtNr (tagNr d.jahr 12 25) = 5 ∨ wtNr (tagNr d.jahr 12 25) = 4
        ∨ wtNr (tagNr d.jahr 12 25) = 6) then .offen
  else .nein

/-- Trifft die Tagart auf das Datum zu? -/
def tagPasst (t : Tagart) (d : Datum) : Wertung :=
  match t with
  | .jeder => .ja
  | .samstag => samstagWert d
  | .sonntag => .ofBool (istSonntag d)
  | .wochenende => .oder (samstagWert d) (.ofBool (istSonntag d))
  | .sonnFeiertag => .ofBool (istSonntag d || istFeiertag d)
  | .feiertag => .ofBool (istFeiertag d)
  | .wochenendeOderFeiertag => .ofBool (ruhetagArgv d)
  | .werktagsFeiertag =>
    .ofBool (istFeiertag d && decide (wtNr d.toTag ≤ 4) && !(d.monat == 1 && d.tag == 1) && !(d.monat == 12 && d.tag == 25))
  | .feiertagDiBisDo => .ofBool (istFeiertag d && decide (1 ≤ wtNr d.toTag ∧ wtNr d.toTag ≤ 3))
  | .sonnFeiertagVorWerktag =>
    .ofBool ((istSonntag d || istFeiertag d) && !(istSonntag (Datum.ofTag (d.toTag + 1)) || istFeiertag (Datum.ofTag (d.toTag + 1))))
  | .festSamstag => if samstagVorFesttag d then samstagWert d else .nein
  | .christbaumSonntag => .ofBool (istSonntag d && christbaumZeit d.monat d.tag)
  | .christbaumSamstag =>
    if istSamstag d then
      let sonntagPasst := christbaumZeit (Datum.ofTag (d.toTag + 1)).monat (Datum.ofTag (d.toTag + 1)).tag
      let samstagPasst := christbaumZeit d.monat d.tag
      if sonntagPasst && samstagPasst then samstagWert d
      else if sonntagPasst || samstagPasst then .und .offen (samstagWert d)
      else .nein
    else .nein
  | .samstagVorMontagsfeiertag =>
    if istSamstag d && istFeiertag (Datum.ofTag (d.toTag + 2)) then samstagWert d else .nein
  | .ersterDoppelfeiertag => .ofBool (istFeiertag d && istFeiertag (Datum.ofTag (d.toTag + 1)))
  | .waescherei => waeschereiTag d
  | .jahresabschlussTag => .ofBool (d.monat == 1 && (d.tag == 1 || d.tag == 6))

/-- Ein Zeitraum im Jahr, beide Tage eingeschlossen; `vm` bis `bm` darf über den Jahreswechsel gehen. -/
structure Saison where
  /-- Monat des Beginns. -/
  vm : Nat
  /-- Tag des Beginns. -/
  vt : Nat
  /-- Monat des Endes. -/
  bm : Nat
  /-- Tag des Endes. -/
  bt : Nat
  deriving DecidableEq, Repr

/-- Liegt das Datum in der Saison? -/
def inSaison (s : Saison) (d : Datum) : Bool :=
  let x := d.monat * 100 + d.tag
  let v := s.vm * 100 + s.vt
  let b := s.bm * 100 + s.bt
  if v ≤ b then decide (v ≤ x ∧ x ≤ b) else decide (v ≤ x ∨ x ≤ b)

/-- Ein Zeitraum der Anlage: Tagart, Uhrzeit (Minuten ab Mitternacht, `von` eingeschlossen, `bis` ausgeschlossen),
    Saison und höchste Zahl der Tage. -/
structure Fenster where
  /-- Gemeinte Tage. -/
  tag : Tagart
  /-- Erste erfasste Minute. -/
  von : Nat := 0
  /-- Erste nicht mehr erfasste Minute. -/
  bis : Nat := 1440
  /-- Jahreszeit, `none`: das ganze Jahr. -/
  saison : Option Saison := none
  /-- Höchste Zahl solcher Tage im Zeitraum, `none`: unbegrenzt. -/
  hoechstens : Option Nat := none
  deriving DecidableEq, Repr

/-- Ist die Zahl der Tage gedeckt? Ohne Grenze `ja`, ohne Angabe `offen`. -/
def zahlPasst (grenze zahl : Option Nat) : Wertung :=
  match grenze, zahl with
  | none, _ => .ja
  | some _, none => .offen
  | some g, some z => .ofBool (decide (z ≤ g))

/-- Liegt der Zeitpunkt (Datum `d`, Minute `m`, `zahl`-ter Tag) im Fenster? -/
def Fenster.passt (f : Fenster) (d : Datum) (m : Nat) (zahl : Option Nat) : Wertung :=
  .und (tagPasst f.tag d)
    (.und (.ofBool (decide (f.von ≤ m ∧ m < f.bis) && f.saison.all (inSaison · d))) (zahlPasst f.hoechstens zahl))

/-- Liegt der Zeitpunkt in einem der Fenster? -/
def inFenstern (fenster : List Fenster) (d : Datum) (m : Nat) (zahl : Option Nat) : Wertung :=
  fenster.foldl (fun w f => .oder w (f.passt d m zahl)) .nein

/-- Bedingungen, die der Text an eine Tätigkeit knüpft. Ob sie vorliegen, gibt der Aufrufer an. -/
inductive Merkmal where
  | keineUnterbrechung | nurBeiBetriebsruhe | schutzOderBestand | unaufschiebbar | notwendig | unbedingt | erforderlich
  | nichtAusserhalbMoeglich | gaertnerInnung | friedhofOderKrankenhausZeiten | inAnbauzeit | verderblichkeitUndWitterung
  | bundesForst | nichtWaehrendWoche | nurInRuheEinwandfrei | oeffentlichesInteresse | sicherheitOderBautechnik
  | nurWaehrendBauarbeiten | erlaubtesBauvorhaben | bautechnischKontinuierlich | ausflugsgebietOderBad
  | genehmigteVeranstaltung | schulferien | fremdenverkehrsbetrieb | unmittelbarNachEreignis | einmalImJahr
  | behoerdlicheAnordnung | jahresendInventur | verschleisszeitSeit1983 | gegenVerderb | zusammenhangMitZustelldienst
  | antiquitaetenmesse | werksgelaendeUndMesse | kontinuierlichesBauvorhaben | mussInRuhe | unvorhersehbareVerzoegerung
  | kombinierterVerkehr | umkreis65km | verzoegerungImFernverkehr | ausschliesslichTankstellen | lhBewilligung
  | unumgaenglichFuerFunktionOderMontag | internationalerWerktag | befugteStelle | unbedingtesZeitausmass
  | nurGrenzuebertritt | angefuehrterOrt | betriebszeit | keineGewerblicheBetaetigung | unbedingtNotwendigePersonen
  | badOeffnungszeit | unbedingtZurAufrechterhaltung | veranstaltungMitBestellungen | nurZuBestimmterZeit
  | auftragOderOeffentlichesInteresse | nurAmWochenendeMoeglich | notdienst | unvorhersehbar | kurzfristig
  | nichtAusserhalbAusSicherheitOderVerkehr | vonVerordnungFestgesetzt | behoerdlichBewilligt | voruebergehend
  | gesetzlicherAuftrag | dringendAussergewoehnlich | unzumutbarZuVerschieben | dringendImOeffentlichenInteresse
  | gesetzlicheAufgabe | nichtAnWerktagen | erhoehtesAufkommen | einMitarbeiter | erlaubteTaetigkeiten
  | hotelOderWellness | richterAuftragOderBesondereUmstaende | hausdurchsuchungInRuhe | terminInRuhe | dringend
  | bereitschaftsdienst | nichtImRegelablaufMoeglich | nichtBisSamstag15 | sonstVerderben
  -- Industrie (Abschnitte II bis X)
  | warmbehandlungNoetig | vorratReichtNicht | kampagne | witterung | jedesZweiteWochenende | chargenFortfuehrung
  | wassermangel | wasserkraft | massgenauigkeit | durchsatzOderAnheizzeit | vorRuheAngezuendet
  | nurBeiEinschraenkung | erntezeit | gesetzlichErforderlich
  | kartoffelkampagne | tunnelofen | kontinuitaet | konstanteTemperatur | vollkontinuierlich | thermischeProzesse
  | kontinuierlicheWaermebehandlung | automatikOderGrossguss | nurUebernahmeOderLagern | kontinuierlicherStofffluss
  | mehrereRuhetage | abgabestellenVerkehr | nichtBauwirtschaft | sachbezug | ortLangegg | nichtInBadErfasst
  | imBewilligtenZeitraum | nichtVerhinderbar | biologischOderChemischNotwendig | betriebsstillstandAuftraggeber
  | sofortigerAnschluss | reduktionsofenVerbunden
  deriving DecidableEq, Repr

/-- Eine Zeile der Anlage, so weit sie gerechnet wird. `forderungen` ist eine Liste von Bedingungen, die alle vorliegen
    müssen; jede Bedingung ist eine Liste von Alternativen. -/
structure Posten where
  /-- Abschnitt I bis XVII als Zahl. -/
  abschnitt : Nat
  /-- Ziffer mal 10, mit 1 für den Zusatz ‚a‘. -/
  code : Nat
  /-- Zeiträume; leer: zu jeder Zeit. -/
  fenster : List Fenster := []
  /-- Zeiten, in denen der Wortlaut nicht entscheidet. -/
  zweifel : List Fenster := []
  /-- Bedingungen. -/
  forderungen : List (List Merkmal) := []
  /-- Das Maß muss größer sein als diese Zahl. -/
  mehrAls : Option Nat := none
  /-- Das Maß muss mindestens diese Zahl sein. -/
  mindestens : Option Nat := none
  /-- Erst seit diesem Tag in der Anlage. -/
  seit : Datum := ⟨2019, 4, 16⟩
  /-- Das Maß darf höchstens diese Zahl sein. -/
  maximal : Option Nat := none
  /-- Die Buchstaben der Ziffer, die die Zeile deckt: a = 10, b = 20, die Unterbuchstaben aa = +1, bb = +2. -/
  lits : List Nat := []
  deriving DecidableEq, Repr

/-- Abschnitt und Ziffer (Abschnitt · 1000 + Code) mit den Bedingungen einer Zeile; für die Zeilentabellen. -/
def Posten.zeile (p : Posten) : Nat × List (List Merkmal) := (p.abschnitt * 1000 + p.code, p.forderungen)

/-- Die Zeitangaben einer Zeile. -/
def Posten.zeit (p : Posten) : Nat × List Fenster × List Fenster × Option Nat × Option Nat × Datum × Option Nat :=
  (p.abschnitt * 1000 + p.code, p.fenster, p.zweifel, p.mehrAls, p.mindestens, p.seit, p.maximal)

/-- Hat die Zeile eine Zeitangabe, eine Schwelle oder einen späteren Beginn? -/
def Posten.hatZeit (p : Posten) : Bool :=
  !(p.fenster.isEmpty && p.zweifel.isEmpty && p.mehrAls.isNone && p.mindestens.isNone && p.seit == ⟨2019, 4, 16⟩
    && p.maximal.isNone)

/-- Gilt eine Bedingung (eine der Alternativen)? -/
def bedingungWert (erfuellt : Merkmal → Wertung) (alternativen : List Merkmal) : Wertung :=
  alternativen.foldl (fun w k => .oder w (erfuellt k)) .nein

/-- Liegen alle Bedingungen vor? -/
def bedingungenWert (erfuellt : Merkmal → Wertung) (forderungen : List (List Merkmal)) : Wertung :=
  forderungen.foldl (fun w b => .und w (bedingungWert erfuellt b)) .ja

/-- Hält das Maß die Schwellen ein? Ohne Angabe `offen`. -/
def massWert (mehrAls mindestens maximal mass : Option Nat) : Wertung :=
  match mehrAls, mindestens, maximal, mass with
  | none, none, none, _ => .ja
  | _, _, _, none => .offen
  | a, b, c, some x =>
    .ofBool (a.all (fun g => decide (g < x)) && b.all (fun g => decide (g ≤ x)) && c.all (fun g => decide (x ≤ g)))

/-- Liegt der Zeitpunkt in einem Zeitraum der Zeile? In einem Zweifelsfall `offen`. -/
def zeitWert (p : Posten) (d : Datum) (m : Nat) (zahl : Option Nat) : Wertung :=
  if p.fenster.isEmpty then .ja
  else
    match inFenstern p.fenster d m zahl with
    | .nein => if inFenstern p.zweifel d m zahl = .nein then .nein else .offen
    | w => w

/-- § 1 Abs 1 ARG-VO: Ist die Tätigkeit nach dieser Zeile der Anlage zum Zeitpunkt zugelassen? `faellt`: Fällt die Arbeit
    unter die Beschreibung der Zeile? `none`: ungültiges Datum, kein Samstag, Sonntag oder Feiertag, oder vor dem
    16. April 2019. `nein` heißt nur, dass diese Zeile die Arbeit nicht erlaubt.
    @key 10008556/p1/abs1 -/
def zulaessig (p : Posten) (faellt : Wertung) (erfuellt : Merkmal → Wertung) (mass : Option Nat) (d : Datum) (m : Nat)
    (zahl : Option Nat) : Option Wertung :=
  if !d.gueltig || decide (1440 ≤ m) || !ruhetagArgv d || Datum.lt d anlageGelesenAb then none
  else if Datum.lt d p.seit then some .nein
  else some (.und faellt (.und (zeitWert p d m zahl)
    (.und (bedingungenWert erfuellt p.forderungen) (massWert p.mehrAls p.mindestens p.maximal mass))))

/-- **Satz (‚bis‘ schließt die volle Stunde aus):** Am Samstag, 2. Jänner 2027, erfasst ein Fenster bis 18 Uhr die Minute
    17.59, nicht die Minute 18.00. -/
theorem fenster_bis_ausgeschlossen :
    (Fenster.passt { tag := .samstag, bis := 18 * 60 } ⟨2027, 1, 2⟩ (18 * 60 - 1) none,
     Fenster.passt { tag := .samstag, bis := 18 * 60 } ⟨2027, 1, 2⟩ (18 * 60) none) = (.ja, .nein) := by decide

/-- **Satz (Feiertag am Samstag):** Am 1. Mai 2027 entscheidet ein Zeitraum ‚an Samstagen‘ nicht; am Sonntag danach gilt er
    nicht. -/
theorem samstag_feiertag_offen :
    (tagPasst .samstag ⟨2027, 5, 1⟩, tagPasst .samstag ⟨2027, 5, 2⟩) = (.offen, .nein) := by decide

/-- **Satz (keine Antwort vor dem gelesenen Stand):** Am Samstag, 13. April 2019, antwortet das Modell nicht, am
    20. April 2019 schon. -/
theorem vor_2019_keine_antwort (w : Wertung) :
    zulaessig { abschnitt := 13, code := 10 } w (fun _ => .ja) none ⟨2019, 4, 13⟩ 600 none = none
      ∧ (zulaessig { abschnitt := 13, code := 10 } w (fun _ => .ja) none ⟨2019, 4, 20⟩ 600 none).isSome = true := by
  cases w <;> decide

/-- **Satz (Muttertag und Advent):** Der Muttertag ist der zweite Sonntag im Mai, der vierte Adventsonntag liegt vom 18. bis
    24. Dezember. -/
theorem muttertag_und_advent :
    [muttertag 2022, muttertag 2023, muttertag 2027] = [tagNr 2022 5 8, tagNr 2023 5 14, tagNr 2027 5 9]
      ∧ adventsonntage 2022 = [tagNr 2022 11 27, tagNr 2022 12 4, tagNr 2022 12 11, tagNr 2022 12 18]
      ∧ adventsonntage 2023 = [tagNr 2023 12 3, tagNr 2023 12 10, tagNr 2023 12 17, tagNr 2023 12 24]
      ∧ adventsonntage 2027 = [tagNr 2027 11 28, tagNr 2027 12 5, tagNr 2027 12 12, tagNr 2027 12 19] := by decide

/-- **Satz (Samstage vor Festtagen 2027):** Genau diese Samstage des Jahres liegen vor einem Festtag der Blumenzeile. -/
theorem samstage_vor_festtagen_2027 :
    ((List.range 52).map (fun i => Datum.ofTag (tagNr 2027 1 2 + 7 * i))).filter samstagVorFesttag
      = [⟨2027, 2, 13⟩, ⟨2027, 3, 27⟩, ⟨2027, 5, 8⟩, ⟨2027, 5, 15⟩, ⟨2027, 10, 23⟩, ⟨2027, 10, 30⟩, ⟨2027, 11, 27⟩,
         ⟨2027, 12, 4⟩, ⟨2027, 12, 11⟩, ⟨2027, 12, 18⟩, ⟨2027, 12, 25⟩]
      ∧ samstagVorFesttag ⟨2027, 5, 9⟩ = false ∧ samstagVorFesttag ⟨2022, 12, 31⟩ = true
      ∧ [⟨2022, 12, 24⟩, ⟨2023, 12, 30⟩, ⟨2026, 2, 7⟩, ⟨2026, 2, 14⟩, ⟨2025, 11, 1⟩, ⟨2026, 5, 16⟩, ⟨2026, 10, 31⟩].map samstagVorFesttag
        = [true, true, true, false, false, false, true] := by decide +kernel

/-- **Satz (Wäschereien):** Christi Himmelfahrt und Fronleichnam immer; die drei anderen Feiertage nur am Donnerstag; vom
    25. und 26. Dezember einer, wenn sie an einen Sonntag anschließen. -/
theorem waescherei_tage :
    [⟨2027, 5, 6⟩, ⟨2027, 5, 27⟩, ⟨2027, 5, 5⟩, ⟨2024, 8, 15⟩, ⟨2027, 8, 15⟩, ⟨2023, 10, 26⟩, ⟨2027, 10, 26⟩,
     ⟨2022, 12, 8⟩, ⟨2027, 12, 8⟩, ⟨2024, 8, 8⟩, ⟨2024, 9, 26⟩, ⟨2022, 9, 8⟩].map waeschereiTag
      = [.ja, .ja, .nein, .ja, .nein, .ja, .nein, .ja, .nein, .nein, .nein, .nein]
      ∧ [⟨2022, 12, 25⟩, ⟨2023, 12, 25⟩, ⟨2023, 12, 26⟩, ⟨2026, 12, 25⟩, ⟨2027, 12, 26⟩, ⟨2024, 12, 25⟩, ⟨2025, 12, 25⟩,
          ⟨2029, 12, 25⟩, ⟨2023, 12, 27⟩, ⟨2023, 12, 24⟩, ⟨2023, 11, 25⟩].map waeschereiTag
        = [.offen, .offen, .offen, .offen, .offen, .nein, .nein, .nein, .nein, .nein, .nein] := by decide +kernel

/-- **Satz (Tagarten):** Je Tagart die erfassten und die knapp nicht erfassten Tage. -/
theorem tagarten_raender :
    ([(.jeder, ⟨2027, 1, 4⟩), (.samstag, ⟨2027, 1, 2⟩), (.samstag, ⟨2027, 1, 3⟩), (.sonntag, ⟨2027, 1, 3⟩),
      (.sonntag, ⟨2027, 1, 6⟩), (.wochenende, ⟨2027, 1, 2⟩), (.wochenende, ⟨2027, 1, 3⟩), (.wochenende, ⟨2027, 1, 6⟩),
      (.wochenende, ⟨2027, 5, 1⟩), (.sonnFeiertag, ⟨2027, 1, 6⟩), (.sonnFeiertag, ⟨2027, 1, 3⟩),
      (.sonnFeiertag, ⟨2027, 1, 2⟩), (.feiertag, ⟨2027, 1, 6⟩), (.feiertag, ⟨2027, 1, 3⟩),
      (.wochenendeOderFeiertag, ⟨2027, 1, 6⟩), (.wochenendeOderFeiertag, ⟨2027, 1, 4⟩)] : List (Tagart × Datum)).map
        (fun p => tagPasst p.1 p.2)
      = [.ja, .ja, .nein, .ja, .nein, .ja, .ja, .nein, .offen, .ja, .ja, .nein, .ja, .nein, .ja, .nein]
    ∧ ([(.werktagsFeiertag, ⟨2027, 1, 6⟩), (.werktagsFeiertag, ⟨2027, 1, 1⟩), (.werktagsFeiertag, ⟨2026, 12, 25⟩),
        (.werktagsFeiertag, ⟨2024, 12, 26⟩), (.werktagsFeiertag, ⟨2027, 8, 15⟩), (.werktagsFeiertag, ⟨2027, 5, 1⟩),
        (.werktagsFeiertag, ⟨2027, 1, 4⟩), (.werktagsFeiertag, ⟨2026, 5, 1⟩), (.feiertagDiBisDo, ⟨2027, 1, 6⟩),
        (.feiertagDiBisDo, ⟨2026, 1, 6⟩), (.feiertagDiBisDo, ⟨2025, 5, 1⟩), (.feiertagDiBisDo, ⟨2026, 5, 1⟩),
        (.feiertagDiBisDo, ⟨2025, 12, 8⟩), (.feiertagDiBisDo, ⟨2027, 1, 5⟩)] : List (Tagart × Datum)).map
          (fun p => tagPasst p.1 p.2)
      = [.ja, .nein, .nein, .ja, .nein, .nein, .nein, .ja, .ja, .ja, .ja, .nein, .nein, .nein]
    ∧ ([(.sonnFeiertagVorWerktag, ⟨2027, 1, 3⟩), (.sonnFeiertagVorWerktag, ⟨2027, 1, 6⟩),
        (.sonnFeiertagVorWerktag, ⟨2027, 1, 2⟩), (.sonnFeiertagVorWerktag, ⟨2027, 5, 16⟩),
        (.sonnFeiertagVorWerktag, ⟨2027, 12, 25⟩), (.christbaumSonntag, ⟨2027, 12, 12⟩),
        (.christbaumSonntag, ⟨2027, 12, 5⟩), (.christbaumSonntag, ⟨2027, 12, 13⟩), (.christbaumSamstag, ⟨2027, 12, 11⟩),
        (.christbaumSamstag, ⟨2027, 12, 4⟩), (.christbaumSamstag, ⟨2027, 12, 12⟩), (.festSamstag, ⟨2027, 5, 8⟩),
        (.festSamstag, ⟨2027, 5, 22⟩), (.festSamstag, ⟨2027, 12, 25⟩)] : List (Tagart × Datum)).map
          (fun p => tagPasst p.1 p.2)
      = [.ja, .ja, .nein, .nein, .nein, .ja, .nein, .nein, .offen, .nein, .nein, .ja, .nein, .offen]
    ∧ ([(.samstagVorMontagsfeiertag, ⟨2026, 10, 24⟩), (.samstagVorMontagsfeiertag, ⟨2027, 1, 2⟩),
        (.samstagVorMontagsfeiertag, ⟨2026, 10, 25⟩), (.samstagVorMontagsfeiertag, ⟨2027, 5, 15⟩),
        (.ersterDoppelfeiertag, ⟨2026, 12, 25⟩), (.ersterDoppelfeiertag, ⟨2026, 12, 26⟩),
        (.ersterDoppelfeiertag, ⟨2026, 12, 24⟩), (.ersterDoppelfeiertag, ⟨2027, 1, 6⟩), (.waescherei, ⟨2027, 5, 6⟩),
        (.jahresabschlussTag, ⟨2027, 1, 1⟩), (.jahresabschlussTag, ⟨2027, 1, 6⟩), (.jahresabschlussTag, ⟨2027, 1, 2⟩),
        (.jahresabschlussTag, ⟨2027, 1, 7⟩), (.jahresabschlussTag, ⟨2027, 1, 5⟩), (.jahresabschlussTag, ⟨2027, 2, 1⟩),
        (.jahresabschlussTag, ⟨2027, 2, 6⟩), (.jahresabschlussTag, ⟨2026, 12, 31⟩)] : List (Tagart × Datum)).map
          (fun p => tagPasst p.1 p.2)
      = [.ja, .nein, .nein, .ja, .ja, .nein, .nein, .nein, .ja, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein] := by
  decide +kernel

/-- **Satz (Jahreszeit):** Anfang und Ende zählen mit, auch über den Jahreswechsel und bei einem einzigen Tag. -/
theorem saison_raender :
    ([(3, 31), (4, 1), (4, 30), (5, 1), (2, 28)].map (fun t => inSaison ⟨4, 1, 4, 30⟩ ⟨2027, t.1, t.2⟩),
     [(9, 30), (10, 1), (12, 31), (1, 1), (4, 30), (5, 1)].map (fun t => inSaison ⟨10, 1, 4, 30⟩ ⟨2027, t.1, t.2⟩),
     [(8, 14), (8, 15), (8, 16)].map (fun t => inSaison ⟨8, 15, 8, 15⟩ ⟨2027, t.1, t.2⟩),
     [(5, 31), (6, 1), (7, 1), (7, 31), (8, 1)].map (fun t => inSaison ⟨6, 1, 7, 31⟩ ⟨2027, t.1, t.2⟩))
      = ([false, true, true, false, false], [false, true, true, true, true, false], [false, true, false],
         [false, true, true, true, false]) := by decide

/-- **Satz (Schwellen):** ‚Mehr als‘ schließt die Grenze aus, ‚mindestens‘ und ‚höchstens‘ ein; ohne Angabe bleibt es offen. -/
theorem schwellen_raender :
    [massWert (some 152) none none (some 152), massWert (some 152) none none (some 153), massWert none (some 20) none (some 19),
     massWert none (some 20) none (some 20), massWert (some 152) none none none, massWert none (some 20) none none,
     massWert none none none none, massWert (some 1) (some 5) none (some 3), massWert none none (some 2) (some 2),
     massWert none none (some 2) (some 3), massWert none none (some 2) none]
      = [.nein, .ja, .nein, .ja, .offen, .offen, .ja, .nein, .ja, .nein, .offen] := by decide

/-- **Satz (Bedingungen und Zählung):** Alle Bedingungen müssen vorliegen, je Bedingung genügt eine Alternative; die
    höchste Zahl zählt mit. -/
theorem bedingungen_und_zahl :
    (bedingungenWert (fun k => if k = .dringend then .ja else .nein) [[.dringend]],
     bedingungenWert (fun k => if k = .dringend then .ja else .nein) [[.unbedingt, .dringend]],
     bedingungenWert (fun k => if k = .dringend then .ja else .nein) [[.dringend], [.unbedingt]],
     bedingungenWert (fun _ => .offen) [[.dringend]], bedingungenWert (fun _ => .nein) [])
      = (.ja, .ja, .nein, .offen, .ja)
    ∧ (zahlPasst none none, zahlPasst (some 6) none, zahlPasst (some 6) (some 6), zahlPasst (some 6) (some 7))
      = (.ja, .offen, .ja, .nein) := by decide

/-- **Satz (Eingaben und Stichtage):** Ungültiges Datum, Minute 1440 und Werktage geben keine Antwort; eine neue Zeile gilt
    ab ihrem Tag; das Maß wird gegen die richtige Schwelle geprüft. -/
theorem zulaessig_raender :
    ([(⟨2027, 1, 3⟩, 1439), (⟨2027, 1, 3⟩, 1440), (⟨2026, 12, 34⟩, 600), (⟨2027, 1, 4⟩, 600)] : List (Datum × Nat)).map
        (fun p => zulaessig { abschnitt := 13, code := 10 } .ja (fun _ => .ja) none p.1 p.2 none)
      = [some .ja, none, none, none]
    ∧ [⟨2025, 10, 12⟩, ⟨2025, 10, 18⟩, ⟨2025, 10, 19⟩].map
        (fun d => zulaessig { abschnitt := 9, code := 580, seit := novelle2025 } .ja (fun _ => .ja) none d 600 none)
      = [some .nein, some .ja, some .ja]
    ∧ zulaessig { abschnitt := 5, code := 40, mehrAls := some 152 } .ja (fun _ => .ja) (some 153) ⟨2027, 1, 3⟩ 600 none
      = some .ja
    ∧ zulaessig { abschnitt := 5, code := 40, mehrAls := some 152, forderungen := [[.dringend]] } .ja (fun _ => .nein)
      (some 153) ⟨2027, 1, 3⟩ 600 none = some .nein
    ∧ (zulaessig { abschnitt := 1, code := 10, fenster := [{ tag := .samstag, von := 600, bis := 700 }],
                    zweifel := [{ tag := .samstag, von := 700 }] } .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ 599 none,
       zulaessig { abschnitt := 1, code := 10, fenster := [{ tag := .samstag, von := 600, bis := 700 }],
                    zweifel := [{ tag := .samstag, von := 700 }] } .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ 600 none,
       zulaessig { abschnitt := 1, code := 10, fenster := [{ tag := .samstag, von := 600, bis := 700 }],
                    zweifel := [{ tag := .samstag, von := 700 }] } .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ 700 none)
      = (some .nein, some .ja, some .offen) := by decide +kernel

/-- **Satz (Ränder am Folgetag):** Der Werktag nach einem Sonn- oder Feiertag zählt, nicht der übernächste Tag; die
    Christbaumzeit reicht vom 12. bis 24. Dezember, beim Samstag zählen der folgende Sonntag und der Tag selbst: Liegt nur
    einer der beiden in der Zeit (11. und 24. Dezember 2027), bleibt es offen. -/
theorem folgetag_und_christbaumzeit :
    [⟨2027, 10, 24⟩, ⟨2027, 3, 29⟩].map (tagPasst .sonnFeiertagVorWerktag) = [.ja, .ja]
      ∧ [⟨2022, 12, 11⟩, ⟨2022, 12, 25⟩, ⟨2023, 12, 24⟩].map (tagPasst .christbaumSonntag) = [.nein, .nein, .ja]
      ∧ [⟨2023, 12, 23⟩, ⟨2027, 12, 11⟩, ⟨2027, 12, 18⟩, ⟨2022, 12, 24⟩, ⟨2027, 12, 25⟩, ⟨2027, 12, 4⟩].map
          (tagPasst .christbaumSamstag) = [.ja, .offen, .ja, .offen, .nein, .nein] := by decide +kernel

set_option synthInstance.maxSize 1024 in
/-- **Satz (Zeilentabellen):** Der Schlüssel ist Abschnitt · 1000 + Code; als Zeitangabe zählt jedes Fenster, jeder
    Zweifel, jede Schwelle und jeder spätere Beginn für sich. Ein Werktag nach einem Feiertag kann auch ein Samstag sein
    (1. Jänner 2027). -/
theorem zeilentabellen_hilfen :
    ({ abschnitt := 2, code := 30 } : Posten).zeile = (2030, [])
      ∧ ({ abschnitt := 2, code := 30 } : Posten).zeit = (2030, [], [], none, none, ⟨2019, 4, 16⟩, none)
      ∧ ([{ abschnitt := 1, code := 10 }, { abschnitt := 1, code := 10, fenster := [{ tag := .jeder }] },
          { abschnitt := 1, code := 10, zweifel := [{ tag := .jeder }] }, { abschnitt := 1, code := 10, mehrAls := some 1 },
          { abschnitt := 1, code := 10, mindestens := some 1 }, { abschnitt := 1, code := 10, seit := novelle2025 },
          { abschnitt := 1, code := 10, maximal := some 2 }]
            : List Posten).map Posten.hatZeit = [false, true, true, true, true, true, true]
      ∧ tagPasst .sonnFeiertagVorWerktag ⟨2027, 1, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.ARGV
