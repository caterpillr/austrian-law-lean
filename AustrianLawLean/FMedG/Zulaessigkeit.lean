import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Medizinisch unterstützte Fortpflanzung: Zulässigkeit (§§ 1 bis 3, 4, 11 FMedG)

Fassung: RIS, geltende Fassung am 12. Dezember 2026 (Fortpflanzungsmedizingesetz, BGBl. Nr. 275/1992, zuletzt geändert
durch BGBl. I Nr. 58/2018 und BGBl. I Nr. 61/2025 (VfGH); Gesetzesnummer 10003046). FMedG § 1 (`NOR40168489`), § 2
(`NOR40168490`), § 2a (`NOR40168512`), § 3 (`NOR40168491`), § 4 (`NOR40168492`), § 11 (`NOR40168498`). Zum Vergleich
ABGB § 144 (`NOR40258355`). Quelle: RIS, CC BY 4.0.

Zitate:
* **§ 1 Abs 1 FMedG:** „Medizinisch unterstützte Fortpflanzung im Sinn dieses Bundesgesetzes ist die Anwendung
  medizinischer Methoden zur Herbeiführung einer Schwangerschaft auf andere Weise als durch Geschlechtsverkehr.“
* **§ 1 Abs 2 FMedG:** „Methoden der medizinisch unterstützten Fortpflanzung im Sinn des Abs. 1 sind insbesondere 1. das
  Einbringen von Samen in die Geschlechtsorgane einer Frau, 2. die Vereinigung von Eizellen mit Samenzellen außerhalb des
  Körpers einer Frau, 3. das Einbringen von entwicklungsfähigen Zellen in die Gebärmutter oder den Eileiter einer Frau und
  4. das Einbringen von Eizellen oder von Eizellen mit Samen in die Gebärmutter oder den Eileiter einer Frau.“
* **§ 2 Abs 1 FMedG:** „Eine medizinisch unterstützte Fortpflanzung ist nur in einer Ehe, in einer eingetragenen
  Partnerschaft oder in einer Lebensgemeinschaft zulässig.“
* **§ 2 Abs 2 FMedG:** „Eine medizinisch unterstützte Fortpflanzung ist ferner nur zulässig, wenn 1. nach dem Stand der
  Wissenschaft und Erfahrung alle anderen möglichen und den Ehegatten oder Lebensgefährten zumutbaren Behandlungen zur
  Herbeiführung einer Schwangerschaft durch Geschlechtsverkehr erfolglos gewesen oder aussichtslos sind oder 2. ein
  Geschlechtsverkehr zur Herbeiführung einer Schwangerschaft den Ehegatten oder Lebensgefährten wegen der ernsten Gefahr der
  Übertragung einer schweren Infektionskrankheit auf Dauer nicht zumutbar ist oder 3. eine Schwangerschaft bei einer von zwei
  miteinander in eingetragener Partnerschaft oder Lebensgemeinschaft lebenden Frauen herbeigeführt werden soll oder 4. sie zum
  Zweck einer nach § 2a zulässigen Präimplantationsdiagnostik vorgenommen werden muss.“
* **§ 2a Abs 1 FMedG:** „Eine Präimplantationsdiagnostik ist nur zulässig, wenn 1. nach drei oder mehr Übertragungen
  entwicklungsfähiger Zellen keine Schwangerschaft herbeigeführt werden konnte und Grund zur Annahme besteht, dass dies auf
  die genetische Disposition der entwicklungsfähigen Zellen und nicht auf andere Ursachen zurückzuführen ist, oder 2.
  zumindest drei ärztlich nachgewiesene Fehl- oder Totgeburten spontan eintraten und diese mit hoher Wahrscheinlichkeit ihre
  Ursache in der genetischen Disposition des Kindes hatten oder 3. auf Grund der genetischen Disposition zumindest eines
  Elternteils die ernste Gefahr besteht, dass es zu einer Fehl- oder Totgeburt oder zu einer Erbkrankheit des Kindes kommt.“
* **§ 3 FMedG:** „(1) Für eine medizinisch unterstützte Fortpflanzung dürfen außer in den in Abs. 2 und 3 geregelten Fällen
  nur die Eizellen und der Samen der Ehegatten, eingetragenen Partner oder Lebensgefährten verwendet werden. (2) Der Samen
  einer dritten Person darf ausnahmsweise dann verwendet werden, wenn der des Ehegatten oder Lebensgefährten nicht
  fortpflanzungsfähig ist oder eine medizinisch unterstützte Fortpflanzung in einer eingetragenen Partnerschaft oder
  Lebensgemeinschaft von zwei Frauen vorgenommen werden soll. (3) Die Eizellen einer dritten Person dürfen ausnahmsweise dann
  verwendet werden, wenn die der Frau, bei der die Schwangerschaft herbeigeführt werden soll, nicht fortpflanzungsfähig sind
  und diese Frau zum Zeitpunkt des Behandlungsbeginns das 45. Lebensjahr noch nicht vollendet hat.“
* **§ 4 Abs 2 FMedG:** „Eine medizinisch unterstützte Fortpflanzung darf nur in einer hiefür zugelassenen Krankenanstalt
  durchgeführt werden; die Methode nach § 1 Abs. 2 Z 1 darf jedoch auch in einer Ordinationsstätte eines Facharztes für
  Frauenheilkunde und Geburtshilfe angewendet werden, sofern dabei der Samen des Ehegatten oder Lebensgefährten verwendet
  wird.“
* **§ 11 Satz 1 FMedG:** „Eine medizinisch unterstützte Fortpflanzung mit dem Samen oder den Eizellen dritter Personen darf
  nur in einer zugelassenen Krankenanstalt (§ 5 Abs. 2) vorgenommen werden.“
* **§ 144 Abs 1 Z 1 und Abs 2 Z 1 ABGB** (zum Vergleich): Vater ist der Mann, „der mit der Mutter im Zeitpunkt der Geburt
  des Kindes verheiratet oder in eingetragener Partnerschaft verbunden ist“; anderer Elternteil ist „die Frau oder andere
  Person, 1. die mit der Mutter im Zeitpunkt der Geburt des Kindes verheiratet oder in eingetragener Partnerschaft verbunden
  ist“.

## Rechtsprechung

* **OGH RS0106728** (1Ob2259/96d, 16. 12. 1996, `ECLI:AT:OGH0002:1996:RS0106728`, zu § 2 FMedG in der damaligen Fassung):
  `ECLI:AT:OGH0002:1996:RS0106728`: »Eine medizinisch unterstützte Fortpflanzung ist nach dem Tod eines der beiden verheirateten oder in aufrechter
  Lebensgemeinschaft lebenden Elternteile oder nach deren Scheidung oder Trennung (post mortem vel divortium) ausnahmslos
  unzulässig.« Der Wortlaut des § 2 Abs 1 („nur in einer Ehe, in einer eingetragenen Partnerschaft oder in einer
  Lebensgemeinschaft“) sagt nicht ausdrücklich, dass die Beziehung im Zeitpunkt der Behandlung noch bestehen muss; der
  Rechtssatz sagt es. Ihn auf die heutige Fassung mit der eingetragenen Partnerschaft zu übertragen, ist **Anwendung**
  (`nach_tod_oder_trennung_unzulaessig`).
* **VfGH G16/2013 ua** (10. 12. 2013, `ECLI:AT:VFGH:2013:G16.2013`, Rechtssatz): »Aufhebung der Wortfolge "von Personen verschiedenen Geschlechts" in §2 Abs1, des §2 Abs2 sowie §3 Abs1 und Abs2 FortpflanzungsmedizinG - FMedG.« Leitsatz
  `ECLI:AT:VFGH:2013:G16.2013`: »Verfassungswidrigkeit des Ausschlusses gleichgeschlechtlicher Lebensgemeinschaften von Frauen von medizinisch unterstützter Fortpflanzung mittels Samenspende«. Die heutige Fassung von § 2 Abs 2 Z 3 und § 3 Abs 2 stammt aus dem
  Fortpflanzungsmedizinrechts-Änderungsgesetz 2015 (BGBl. I Nr. 35/2015, § 26 Abs 2 FMedG). Quelle für die Geschichte, kein
  eigener Satz.
* **VfGH G14/10 ua** (2. 10. 2012, `ECLI:AT:VFGH:2012:G14.2010`, Rechtssatz, zu § 2 Abs 2 in der Fassung BGBl. I Nr. 135/2009,
  der die beiden Fälle der heutigen Z 1 und Z 2 noch ohne Ziffern enthielt, den ersten ohne die Worte „den Ehegatten oder
  Lebensgefährten“): `ECLI:AT:VFGH:2012:G14.2010`: »Jede medizinisch unterstützte Fortpflanzung gemäß §2 Abs2 FMedG unterliegt einer allgemeinen Zulässigkeitsvoraussetzung, die nach Wortlaut und Zweck der Norm offenkundig nur von Partnern in heterosexuellen Lebensgemeinschaften erfüllt werden kann«. Das Modell liest die Wertungen der Z 1 und Z 2 daher nur für
  Frau und Mann (**Anwendung** auf die geltende Fassung, `paarungsteil`, `z3_nennt_ehe_nicht`).
* **VfGH G230/2021** (30. 6. 2022, `ECLI:AT:VFGH:2022:G230.2021`, Aufhebung in § 144 ABGB, Volltext): »Demgegenüber gilt gemäß §144 Abs2 Z1 ABGB bei Verbindungen zweier Frauen in Form der Ehe oder eingetragenen Partnerschaft die Partnerin der Mutter nur unter der Voraussetzung einer medizinisch unterstützten Fortpflanzung als "anderer Elternteil".« Der Gesetzgeber
  dürfe die Mutter, wenn sie gemeinsam mit ihrer Partnerin den Schutz der sozialen Familie in einer gleichgeschlechtlichen
  Ehe oder (eingetragenen) Partnerschaft verwirklichen wolle, nicht zu einer medizinisch unterstützten Fortpflanzung nach dem
  FMedG zwingen (Umschreibung). Der VfGH geht also davon aus, dass auch zwei verheirateten Frauen die Behandlung nach dem FMedG offensteht;
  § 2 Abs 2 Z 3 und § 3 Abs 2 legt er dabei nicht aus.
* Abfrage (RIS, 12. 12. 2026): `ris.py judikatur "FMedG §2"`, `"FMedG §3"` (Justiz: RS0106728 und RS0126638, der
  Gesetzesprüfungsantrag des OGH zur Fassung 2009; zu § 3 kein Treffer), `"FortpflanzungsmedizinG"` (VfGH: 12 Rechtssätze,
  davon G14/10, G16/2013, G230/2021, G52/2024 gelesen), VwGH: nur Ro 2025/13/0034 (siehe `IVFFondsG/Anspruch.lean`). Die
  Volltexte von 1Ob2259/96d, G16/2013, G52/2024 und Ro 2025/13/0034 sind gelesen (RIS-Seiten vom 14. 12. 2026): die
  zitierten Aussagen stehen dort; Abfragen nach Norm „FMedG“ und „FMedG §2“ (Justiz, 14. 12. 2026) nennen keine
  Entscheidung nach 2014.

## Befunde

* **Frau und Mann brauchen eine ärztliche Wertung** (`frau_mann_braucht_wertung`): Für ein Paar aus Frau und Mann ist eine
  medizinisch unterstützte Fortpflanzung im Modell nur zulässig, wenn eine der Wertungen der Z 1 oder Z 2 bejaht ist oder
  der Zweck einer zulässigen Präimplantationsdiagnostik (Z 4); für zwei Frauen in eingetragener Partnerschaft oder
  Lebensgemeinschaft genügt die Tatsache der Paarung (Z 3, `zwei_frauen_ohne_wertung`).
* **Wortlaut und Ehe zweier Frauen** (`z3_nennt_ehe_nicht`, `fremdsamen_ehe_zweier_frauen`): § 2 Abs 2 Z 3 und § 3 Abs 2
  nennen für zwei Frauen nur „eingetragener Partnerschaft oder Lebensgemeinschaft“; § 144 ABGB nennt für Vater und anderen
  Elternteil dagegen jeweils „verheiratet oder in eingetragener Partnerschaft“. Für zwei verheiratete Frauen trägt der
  Wortlaut der Z 3 die Zulässigkeit nicht, und die Z 1 und Z 2 können sie nach VfGH G14/10 nicht erfüllen (Anwendung). Ob
  Z 3 entsprechend gilt, führt das Modell als eigene Wertung (`Lage.z3EntsprechendFuerEhe`, Voreinstellung `offen`): offen
  gelassen ist das Ergebnis `offen`, bejaht `zulaessig`, verneint (bei verneinter Z 4) `keineIndikation`. Für den Samen
  eines Dritten gibt § 3 Abs 2 dort `Fremdsamen.nichtGenannt` aus. Keine Entscheidung gefunden, die Z 3 selbst so oder
  anders auslegt (Abfrage oben). Für die entsprechende Geltung spricht VfGH G230/2021 (oben); die Fassung von Z 3 ist außerdem
  älter (BGBl. I Nr. 35/2015) als die Ehe zweier Frauen in Österreich (VfGH G258/2017 ua, 4. 12. 2017).
* **Eingetragene Partner verschiedenen Geschlechts:** § 2 Abs 2 Z 1 und Z 2, § 3 Abs 2 und § 4 Abs 2 sprechen von „Ehegatten
  oder Lebensgefährten“, § 2 Abs 1 und § 3 Abs 1 nennen auch die eingetragenen Partner. Das Modell wendet Z 1, Z 2 und § 4
  Abs 2 auf eingetragene Partner verschiedenen Geschlechts entsprechend an (**Analogie**, `paarungsteil`, `ort`; zu § 4 Abs 2
  sprechen die Erläuterungen zur Regierungsvorlage 445 BlgNR 25. GP davon, dass die Insemination mit dem Samen des Partners erfolgt (Umschreibung)), lässt
  aber die Ausnahme des § 3 Abs 2 offen (`Fremdsamen.nichtGenannt`), weil sie eine Ausnahme („ausnahmsweise“) vom Grundsatz
  des Abs 1 ist (**Lesart**). Keine Entscheidung gefunden.
* **Feststehend schlägt offen** (`nach_tod_oder_trennung_unzulaessig`, `pid_feststehend_unzulaessig`): Fehlt die Beziehung
  oder besteht sie nicht mehr (RS0106728), ist das Ergebnis unzulässig, auch wenn die Wertungen offen sind; ebenso die
  Präimplantationsdiagnostik bei weniger als drei Übertragungen und weniger als drei Fehl- oder Totgeburten, wenn die ernste
  Gefahr der Z 3 verneint ist.
* **Drei als Schwelle** (`pid_unter_drei_nur_z3`, `pid_drei_uebertragungen_grenze`, `pid_drei_fehlgeburten_grenze`): Unter drei Übertragungen und drei Fehl- oder Totgeburten trägt nur die Z 3 die Präimplantationsdiagnostik; an der
  Grenze reichen drei, zwei nicht (an Beispielen gezeigt, bei sonst verneinter Z 3 und verneinten übrigen Wertungen).
* **Eizellen Dritter bis zum Tag vor dem 45. Geburtstag** (`eizellen_dritter_grenze`): Die Altersgrenze des § 3 Abs 3 („das
  45. Lebensjahr noch nicht vollendet“) rechnet das Modell nach der Konvention von `Grundlagen.Lebensalter` (vollendet mit dem
  Anfang des Geburtstags, `Grundlagen.Datum.vollendetAmAnfang`); das ist **Lesart** für den Geburtstag selbst.
* **Monotonie und Exaktheit** (`pruefen_monoton_exakt`, `pid_monoton_exakt`): Entscheidet man offene Wertungen, wird ein
  offenes Ergebnis entschieden und ein entschiedenes bleibt; offen ist es genau dann, wenn zwei Entscheidungen verschieden
  ausgehen.

## Nicht modelliert

* § 2 Abs 3 und § 2a Abs 3 (Vorrang der schonenderen Methode, Kindeswohl), § 2a Abs 2, 4 und 5 (Begriff der Erbkrankheit,
  Umfang der Untersuchung, Geschlechtsbestimmung, Zulassung der Einrichtung): Wertungen und Verfahren.
* Ob die Samen oder Eizellen „fortpflanzungsfähig“ sind (§ 3 Abs 2 und 3): ärztliche Feststellung, im Modell eine Tatsache.
* § 4 Abs 1 und 3 (Facharzt, PID-Einrichtung), § 6 (Mitwirkungsfreiheit), §§ 10, 12 (Zahl der befruchteten Eizellen,
  Untersuchung). §§ 5 und 9 stehen in `FMedG/Einrichtung.lean`.
* Paare zweier Männer und Leihmutterschaft: Das FMedG lässt die Eizellen einer dritten Person nur für die Frau zu, „bei der
  die Schwangerschaft herbeigeführt werden soll“ (§ 3 Abs 3); das Modell kennt nur Paarungen mit dieser Frau.
* Die Strafbestimmungen (§§ 22 bis 25) stehen in `FMedG/Strafen.lean`, die Fassungen vor 2015 in `FMedG/Uebergang.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 2a, 3, 4 Abs 2, 11 FMedG, § 144 ABGB (Vergleich), OGH RS0106728, VfGH G14/10, G16/2013 | `nach_tod_oder_trennung_unzulaessig`, `zwei_frauen_ohne_wertung`, `frau_mann_braucht_wertung`, `z3_nennt_ehe_nicht`, `fremdsamen_ehe_zweier_frauen`, `pid_feststehend_unzulaessig`, `eizellen_dritter_grenze`, `pruefen_monoton_exakt`

namespace AustrianLawLean.FMedG.Zulaessigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt entscheideWertung)

/-! ## Methoden (§ 1 Abs 2) -/

/-- § 1 Abs 2 Z 1 bis 4: die im Gesetz genannten Methoden („insbesondere“; weitere Methoden sind nicht modelliert). -/
inductive Methode where
  /-- Z 1: Einbringen von Samen in die Geschlechtsorgane einer Frau (Insemination). -/
  | samenEinbringen
  /-- Z 2: Vereinigung von Eizellen mit Samenzellen außerhalb des Körpers einer Frau. -/
  | vereinigungAusserhalb
  /-- Z 3: Einbringen von entwicklungsfähigen Zellen in Gebärmutter oder Eileiter. -/
  | zellenEinbringen
  /-- Z 4: Einbringen von Eizellen oder von Eizellen mit Samen in Gebärmutter oder Eileiter. -/
  | eizellenEinbringen
  deriving DecidableEq, Repr

/-- § 1 Abs 2: die Ziffer der Methode. Ausgewiesen (nur die Zuordnung). -/
def Methode.ziffer : Methode → Nat
  | .samenEinbringen => 1
  | .vereinigungAusserhalb => 2
  | .zellenEinbringen => 3
  | .eizellenEinbringen => 4

/-! ## Beziehung und Paarung (§ 2 Abs 1, Abs 2 Z 3) -/

/-- § 2 Abs 1: die Beziehung, in der die Fortpflanzung stattfinden soll. -/
inductive Beziehung where
  | ehe
  | eingetragenePartnerschaft
  | lebensgemeinschaft
  /-- Keine der drei Formen (etwa eine alleinstehende Frau). -/
  | keine
  deriving DecidableEq, Repr

/-- Wer das Paar bildet. Paare zweier Männer sind nicht modelliert (siehe Kopf). -/
inductive Paarung where
  | frauUndMann
  | zweiFrauen
  deriving DecidableEq, Repr

/-- Die Lage nach § 2. Tatsachen sind Pflichtfelder, die Wertungen haben die Voreinstellung `offen`. -/
structure Lage where
  /-- § 2 Abs 1: Beziehung. -/
  beziehung : Beziehung
  /-- Paarung (für Z 3). -/
  paarung : Paarung
  /-- OGH RS0106728: Die Beziehung besteht im Zeitpunkt der Behandlung noch (kein Tod, keine Scheidung oder Trennung). -/
  beziehungAufrecht : Bool
  /-- § 2 Abs 2 Z 4 (Wertung): Die Fortpflanzung muss zum Zweck einer nach § 2a zulässigen Präimplantationsdiagnostik
      vorgenommen werden (etwa `ja`, wenn `pid` den Ausgang `PidErgebnis.zulaessig` ergibt und die Behandlung diesem Zweck
      dient; `offen`, solange die Präimplantationsdiagnostik offen ist). -/
  zweckZulaessigePid : Wertung := .offen
  /-- § 2 Abs 2 Z 1 (Wertung): Nach dem Stand der Wissenschaft und Erfahrung sind alle anderen möglichen und zumutbaren
      Behandlungen erfolglos gewesen oder aussichtslos. Gelesen nur für Frau und Mann (VfGH G14/10, siehe Kopf). -/
  andereBehandlungenErfolglos : Wertung := .offen
  /-- § 2 Abs 2 Z 2 (Wertung): Geschlechtsverkehr ist wegen der ernsten Gefahr der Übertragung einer schweren
      Infektionskrankheit auf Dauer nicht zumutbar. Gelesen nur für Frau und Mann. -/
  infektionsgefahr : Wertung := .offen
  /-- Offene Auslegungsfrage (Wertung): Gilt § 2 Abs 2 Z 3 entsprechend für zwei Frauen, die miteinander verheiratet sind?
      Gelesen nur in dieser Konstellation; der Wortlaut nennt sie nicht, eine Entscheidung zu Z 3 wurde nicht gefunden; für `ja` spricht
      VfGH G230/2021 (siehe Kopf). -/
  z3EntsprechendFuerEhe : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 2 Abs 1 mit RS0106728: Es gibt eine der drei Beziehungen, und sie besteht noch. -/
def beziehungGegeben (l : Lage) : Bool :=
  l.beziehung != .keine && l.beziehungAufrecht

/-- § 2 Abs 2 Z 3 (Wortlaut): zwei Frauen, die „miteinander in eingetragener Partnerschaft oder Lebensgemeinschaft“ leben.
    Die Ehe zweier Frauen nennt der Wortlaut nicht (`z3_nennt_ehe_nicht`). -/
def z3 (l : Lage) : Bool :=
  l.paarung == .zweiFrauen &&
    (l.beziehung == .eingetragenePartnerschaft || l.beziehung == .lebensgemeinschaft)

/-- Der Teil der Indikation, der von der Paarung abhängt: für Frau und Mann die Wertungen der Z 1 und Z 2 (für eingetragene
    Partner verschiedenen Geschlechts **Analogie**: Z 1 und Z 2 nennen nur „Ehegatten oder Lebensgefährten“); für zwei Frauen
    nach VfGH G14/10 (Anwendung auf die geltende Fassung) nie Z 1 oder Z 2, sondern bei Ehe die offene Frage
    `Lage.z3EntsprechendFuerEhe`, sonst `nein` (Z 3 selbst steht in `z3`). -/
def paarungsteil (l : Lage) : Wertung :=
  match l.paarung with
  | .frauUndMann => Wertung.oder l.andereBehandlungenErfolglos l.infektionsgefahr
  | .zweiFrauen => if l.beziehung == .ehe then l.z3EntsprechendFuerEhe else .nein

/-- § 2 Abs 2: die Indikation als Wertung. Z 3 ist eine Tatsache (`ofBool`), Z 4 und der Paarungsteil sind Wertungen; die
    Ziffern stehen mit „oder“ (Kleene). -/
def indikation (l : Lage) : Wertung :=
  Wertung.oder (Wertung.ofBool (z3 l)) (Wertung.oder l.zweckZulaessigePid (paarungsteil l))

/-- § 2 Abs 1 und 2 zusammen als Wertung: Beziehung (Tatsache) und Indikation. -/
def zulaessigW (l : Lage) : Wertung :=
  Wertung.und (Wertung.ofBool (beziehungGegeben l)) (indikation l)

/-- Ergebnis der Prüfung nach § 2. -/
inductive Ergebnis where
  /-- § 2 Abs 1 und 2 sind erfüllt (§ 3, §§ 4 bis 8 sind eigene Voraussetzungen, siehe dort). -/
  | zulaessig
  /-- § 2 Abs 1: keine Ehe, eingetragene Partnerschaft oder Lebensgemeinschaft, oder sie besteht nicht mehr (RS0106728). -/
  | keineBeziehung
  /-- § 2 Abs 2: keine der Ziffern 1 bis 4 trifft zu (die Wertungen sind verneint). -/
  | keineIndikation
  /-- Eine Wertung ist offen und entscheidet das Ergebnis; weder zulässig noch unzulässig. -/
  | offen
  deriving DecidableEq, Repr

/-- § 2 FMedG: Feststehende Mängel (Beziehung) zuerst, dann die Indikation. -/
def pruefen (l : Lage) : Ergebnis :=
  if !beziehungGegeben l then .keineBeziehung
  else
    match indikation l with
    | .ja => .zulaessig
    | .nein => .keineIndikation
    | .offen => .offen

/-! ### Sätze zu § 2 -/

/-- **Rechtsprechungssatz (OGH RS0106728, Anwendung auf die geltende Fassung):** Nach dem Tod eines Partners oder nach
    Scheidung oder Trennung ist die Fortpflanzung unzulässig, bei jeder Indikation und jeder Wertung. Ausgewiesen: Der
    Rechtssatz steckt im Feld `Lage.beziehungAufrecht`; der Satz entfaltet `pruefen`. -/
theorem nach_tod_oder_trennung_unzulaessig (l : Lage) (h : l.beziehungAufrecht = false) :
    pruefen l = .keineBeziehung := by
  simp [pruefen, beziehungGegeben, h]

/-- § 2 Abs 1: Ohne Beziehung (alleinstehende Frau) ist die Fortpflanzung unzulässig, bei jeder Wertung. Ausgewiesen. -/
theorem ohne_beziehung_unzulaessig (l : Lage) (h : l.beziehung = .keine) :
    pruefen l = .keineBeziehung := by
  simp [pruefen, beziehungGegeben, h]

/-- **Satz (Z 3):** Für zwei Frauen in eingetragener Partnerschaft oder Lebensgemeinschaft, die noch besteht, ist § 2
    erfüllt, ohne dass eine Wertung entschieden sein muss. -/
theorem zwei_frauen_ohne_wertung (l : Lage) (hp : l.paarung = .zweiFrauen)
    (hb : l.beziehung = .eingetragenePartnerschaft ∨ l.beziehung = .lebensgemeinschaft)
    (ha : l.beziehungAufrecht = true) : pruefen l = .zulaessig := by
  rcases hb with hb | hb <;>
    simp [pruefen, beziehungGegeben, indikation, z3, hp, hb, ha, Wertung.oder, Wertung.ofBool]

/-- **Satz (Frau und Mann):** Ist ein Paar aus Frau und Mann zulässig behandelbar und ist der Zweck einer zulässigen
    Präimplantationsdiagnostik (Z 4) nicht bejaht, ist eine der Wertungen der Z 1 oder Z 2 bejaht. Ohne ärztliche Wertung
    trägt § 2 Abs 2 die Behandlung nicht. -/
theorem frau_mann_braucht_wertung (l : Lage) (hp : l.paarung = .frauUndMann) (hz : l.zweckZulaessigePid ≠ .ja)
    (h : pruefen l = .zulaessig) :
    l.andereBehandlungenErfolglos = .ja ∨ l.infektionsgefahr = .ja := by
  have hz3 : z3 l = false := by simp [z3, hp]
  unfold pruefen at h
  split at h
  · exact absurd h (by decide)
  · have hi : indikation l = .ja := by
      revert h; generalize indikation l = x; cases x <;> decide
    simp only [indikation, paarungsteil, hz3, hp] at hi
    revert hi hz
    cases l.zweckZulaessigePid <;> cases l.andereBehandlungenErfolglos <;> cases l.infektionsgefahr <;> decide

/-- Lage zweier verheirateter Frauen, alle Wertungen offen (für die Beispiele). -/
def zweiEhefrauen : Lage :=
  { beziehung := .ehe, paarung := .zweiFrauen, beziehungAufrecht := true }

/-- **Satz (Wortlaut der Z 3):** Für zwei verheiratete Frauen ist Z 3 nach dem Wortlaut nicht erfüllt; das Ergebnis hängt an
    der offenen Frage, ob Z 3 entsprechend gilt: offen gelassen `offen`, bejaht `zulaessig`, verneint `keineIndikation`
    (nur wenn auch die Wertung der Z 4 verneint ist, sonst bleibt es `offen`). Die Wertung der Z 1 spielt keine Rolle
    (VfGH G14/10; für Z 1 steht ein Beispiel im Satz, Z 2 ist nicht eigens geprüft). In eingetragener Partnerschaft ist dagegen ohne jede
    Wertung `zulaessig`. -/
theorem z3_nennt_ehe_nicht :
    z3 zweiEhefrauen = false ∧
    pruefen zweiEhefrauen = .offen ∧
    pruefen { zweiEhefrauen with z3EntsprechendFuerEhe := .ja } = .zulaessig ∧
    pruefen { zweiEhefrauen with z3EntsprechendFuerEhe := .nein, zweckZulaessigePid := .nein } = .keineIndikation ∧
    pruefen { zweiEhefrauen with andereBehandlungenErfolglos := .ja } = .offen ∧
    pruefen { zweiEhefrauen with beziehung := .eingetragenePartnerschaft } = .zulaessig := by
  decide

/-- Nicht-Leerheit: jeder Ausgang von `pruefen`, jede Ziffer einzeln. Frau und Mann in Ehe mit bejahter Z 1: zulässig; nur
    Z 2 bejaht: zulässig; nur Z 4 bejaht: zulässig; alle Wertungen verneint: keine Indikation; offen gelassen: offen;
    Lebensgemeinschaft nach Trennung: keine Beziehung. -/
theorem pruefen_beispiele :
    pruefen { beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true,
              andereBehandlungenErfolglos := .ja } = .zulaessig ∧
    pruefen { beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true, zweckZulaessigePid := .nein,
              andereBehandlungenErfolglos := .nein, infektionsgefahr := .ja } = .zulaessig ∧
    pruefen { beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true, zweckZulaessigePid := .ja,
              andereBehandlungenErfolglos := .nein, infektionsgefahr := .nein } = .zulaessig ∧
    pruefen { beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true, zweckZulaessigePid := .nein,
              andereBehandlungenErfolglos := .nein, infektionsgefahr := .nein } = .keineIndikation ∧
    pruefen { beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true } = .offen ∧
    pruefen { beziehung := .lebensgemeinschaft, paarung := .frauUndMann, beziehungAufrecht := false,
              andereBehandlungenErfolglos := .ja } = .keineBeziehung := by
  decide

/-! ### Schnittstelle für den Offen-Ausgang (§ 2) -/

/-- Hilfsfunktion: die vier Wertungen der Lage ersetzen, die Tatsachen bleiben. -/
def Lage.mitWertungen (l : Lage) (p a i e : Wertung) : Lage :=
  { l with zweckZulaessigePid := p, andereBehandlungenErfolglos := a, infektionsgefahr := i, z3EntsprechendFuerEhe := e }

/-- Die Lage als Eingabe: `l'` verfeinert `l`, wenn sich nur die vier Wertungen unterscheiden und diese verfeinern;
    entschieden heißt: keine ist offen. -/
instance : Verfeinerbar Lage :=
  ⟨fun l l' => ∃ p a i e, l' = l.mitWertungen p a i e ∧ Wertung.Verfeinert l.zweckZulaessigePid p ∧
      Wertung.Verfeinert l.andereBehandlungenErfolglos a ∧ Wertung.Verfeinert l.infektionsgefahr i ∧
      Wertung.Verfeinert l.z3EntsprechendFuerEhe e,
   fun l => l.zweckZulaessigePid ≠ .offen ∧ l.andereBehandlungenErfolglos ≠ .offen ∧ l.infektionsgefahr ≠ .offen ∧
      l.z3EntsprechendFuerEhe ≠ .offen⟩

/-- Das Ergebnis als flacher Typ mit dem Offen-Ausgang `Ergebnis.offen`. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Hilfssatz: `zulaessigW` ist monoton (Kleene-Verknüpfungen sind monoton; die Tatsachen bleiben gleich). -/
private theorem zulaessigW_monoton : Monoton zulaessigW := by
  rintro ⟨b, pa, auf, zp, z1, z2, ze⟩ _ ⟨p, a, i, e, rfl, hp, ha, hi, he⟩
  show Wertung.Verfeinert (Wertung.und _ (Wertung.oder _ (Wertung.oder zp _)))
    (Wertung.und _ (Wertung.oder _ (Wertung.oder p _)))
  refine Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono hp ?_))
  cases pa
  · exact Wertung.oder_mono ha hi
  · cases b
    · exact he
    all_goals exact Wertung.verfeinert_refl _

/-- Hilfssatz: `zulaessigW` ist exakt (read-once: jede Wertung kommt höchstens einmal vor; `Exakt.entscheide`). -/
private theorem zulaessigW_exakt : Exakt zulaessigW := by
  refine Grundlagen.WertungSchnittstelle.Exakt.entscheide
    (fun pos l => l.mitWertungen (entscheideWertung l.zweckZulaessigePid (Wertung.ofBool pos))
      (entscheideWertung l.andereBehandlungenErfolglos (Wertung.ofBool pos))
      (entscheideWertung l.infektionsgefahr (Wertung.ofBool pos))
      (entscheideWertung l.z3EntsprechendFuerEhe (Wertung.ofBool pos))) ?_ ?_
  · intro pos l
    exact ⟨_, _, _, _, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
  · rintro pos ⟨b, pa, auf, zp, z1, z2, ze⟩
    cases pa <;> cases b <;>
      simp only [zulaessigW, indikation, beziehungGegeben, z3, paarungsteil, Lage.mitWertungen,
        Grundlagen.WertungSchnittstelle.entscheideWertung_und, Grundlagen.WertungSchnittstelle.entscheideWertung_oder,
        Grundlagen.WertungSchnittstelle.entscheideWertung_ofBool] <;>
      first
        | rfl
        | (rw [Grundlagen.WertungSchnittstelle.entscheideWertung_bestimmt Wertung.nein _ (by decide)]; rfl)
        | (simp only [Grundlagen.WertungSchnittstelle.entscheideWertung_bestimmt Wertung.nein _ (by decide)]; done)

/-- **Satz (Monotonie und Exaktheit, `pruefen`, Schnittstelle):** Entscheidet man die offenen Wertungen, verfeinert sich das
    Ergebnis (offen darf sich entscheiden, Entschiedenes bleibt); und `pruefen` ist genau dann `offen`, wenn zwei
    Entscheidungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). Aus
    `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`. -/
theorem pruefen_monoton_exakt : Monoton pruefen ∧ Exakt pruefen := by
  refine Grundlagen.WertungSchnittstelle.flach_monoton_exakt Ergebnis.offen zulaessigW
    (fun _ => .zulaessig) (fun l => if beziehungGegeben l then .keineIndikation else .keineBeziehung)
    (fun l => ?_) zulaessigW_monoton zulaessigW_exakt
    (fun _ _ _ => rfl) (by rintro l _ ⟨p, a, i, e, rfl, _, _, _, _⟩; rfl)
    (fun _ => by decide) (fun l => by split <;> decide) (fun l _ => by split <;> decide)
  unfold pruefen zulaessigW
  cases hb : beziehungGegeben l <;> simp [Wertung.und, Wertung.ofBool]
  cases indikation l <;> rfl


/-! ## Präimplantationsdiagnostik (§ 2a Abs 1) -/

/-- Die Lage nach § 2a Abs 1: Zählungen sind Tatsachen, die Annahmen über die genetische Ursache Wertungen. -/
structure PidLage where
  /-- Z 1: Zahl der Übertragungen entwicklungsfähiger Zellen ohne Schwangerschaft. -/
  uebertragungenOhneSchwangerschaft : Nat
  /-- Z 2: Zahl der ärztlich nachgewiesenen, spontan eingetretenen Fehl- oder Totgeburten. -/
  fehlOderTotgeburten : Nat
  /-- Z 1 (Wertung): Grund zur Annahme, dass dies auf die genetische Disposition der Zellen zurückzuführen ist. -/
  genetischeUrsacheAnzunehmen : Wertung := .offen
  /-- Z 2 (Wertung): Die Fehl- oder Totgeburten hatten mit hoher Wahrscheinlichkeit ihre Ursache in der genetischen
      Disposition des Kindes. -/
  genetischeUrsacheWahrscheinlich : Wertung := .offen
  /-- Z 3 (Wertung): Auf Grund der genetischen Disposition zumindest eines Elternteils besteht die ernste Gefahr einer Fehl-
      oder Totgeburt oder einer Erbkrankheit. -/
  ernsteGefahr : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 2a Abs 1 als Wertung: Z 1 („drei oder mehr“ Übertragungen und Wertung) oder Z 2 („zumindest drei“ und Wertung) oder
    Z 3 (Wertung). -/
def pidW (p : PidLage) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool (decide (3 ≤ p.uebertragungenOhneSchwangerschaft))) p.genetischeUrsacheAnzunehmen)
    (Wertung.oder (Wertung.und (Wertung.ofBool (decide (3 ≤ p.fehlOderTotgeburten))) p.genetischeUrsacheWahrscheinlich)
      p.ernsteGefahr)

/-- Ergebnis nach § 2a Abs 1. -/
inductive PidErgebnis where
  | zulaessig
  /-- Keine Ziffer des § 2a Abs 1 trifft zu. -/
  | unzulaessig
  /-- Eine Wertung ist offen und entscheidet das Ergebnis. -/
  | offen
  deriving DecidableEq, Repr

/-- § 2a Abs 1 FMedG. -/
def pid (p : PidLage) : PidErgebnis :=
  match pidW p with
  | .ja => .zulaessig
  | .nein => .unzulaessig
  | .offen => .offen

/-- **Satz (Schwelle der Z 1, beidseitig):** Mit bejahter Wertung und verneinter Z 3 tragen drei Übertragungen ohne
    Schwangerschaft die Präimplantationsdiagnostik, zwei nicht. -/
theorem pid_drei_uebertragungen_grenze :
    pid { uebertragungenOhneSchwangerschaft := 3, fehlOderTotgeburten := 0, genetischeUrsacheAnzunehmen := .ja,
          ernsteGefahr := .nein } = .zulaessig ∧
    pid { uebertragungenOhneSchwangerschaft := 2, fehlOderTotgeburten := 0, genetischeUrsacheAnzunehmen := .ja,
          ernsteGefahr := .nein } = .unzulaessig := by
  decide

/-- **Satz (Schwelle der Z 2, beidseitig):** ebenso drei gegen zwei Fehl- oder Totgeburten. -/
theorem pid_drei_fehlgeburten_grenze :
    pid { uebertragungenOhneSchwangerschaft := 0, fehlOderTotgeburten := 3, genetischeUrsacheWahrscheinlich := .ja,
          ernsteGefahr := .nein } = .zulaessig ∧
    pid { uebertragungenOhneSchwangerschaft := 0, fehlOderTotgeburten := 2, genetischeUrsacheWahrscheinlich := .ja,
          ernsteGefahr := .nein } = .unzulaessig := by
  decide

/-- **Satz (feststehend schlägt offen):** Bei weniger als drei Übertragungen und weniger als drei Fehl- oder Totgeburten und
    verneinter ernster Gefahr (Z 3) ist die Präimplantationsdiagnostik unzulässig, wie immer die Wertungen der Z 1 und Z 2
    stehen, auch offen. -/
theorem pid_feststehend_unzulaessig (p : PidLage) (h1 : p.uebertragungenOhneSchwangerschaft < 3)
    (h2 : p.fehlOderTotgeburten < 3) (h3 : p.ernsteGefahr = .nein) : pid p = .unzulaessig := by
  have e1 : decide (3 ≤ p.uebertragungenOhneSchwangerschaft) = false := by simp; omega
  have e2 : decide (3 ≤ p.fehlOderTotgeburten) = false := by simp; omega
  unfold pid pidW
  rw [e1, e2, h3]
  cases p.genetischeUrsacheAnzunehmen <;> cases p.genetischeUrsacheWahrscheinlich <;> rfl

/-- **Satz:** Unter drei Übertragungen und drei Fehl- oder Totgeburten ist die Präimplantationsdiagnostik nur über die
    ernste Gefahr der Z 3 zulässig. -/
theorem pid_unter_drei_nur_z3 (p : PidLage) (h1 : p.uebertragungenOhneSchwangerschaft < 3)
    (h2 : p.fehlOderTotgeburten < 3) (h : pid p = .zulaessig) : p.ernsteGefahr = .ja := by
  have e1 : decide (3 ≤ p.uebertragungenOhneSchwangerschaft) = false := by simp; omega
  have e2 : decide (3 ≤ p.fehlOderTotgeburten) = false := by simp; omega
  unfold pid pidW at h
  rw [e1, e2] at h
  revert h
  cases p.genetischeUrsacheAnzunehmen <;> cases p.genetischeUrsacheWahrscheinlich <;> cases p.ernsteGefahr <;> decide

/-- Nicht-Leerheit: der Ausgang `offen` (Voreinstellungen) und Z 3 allein. -/
theorem pid_beispiele :
    pid { uebertragungenOhneSchwangerschaft := 0, fehlOderTotgeburten := 0 } = .offen ∧
    pid { uebertragungenOhneSchwangerschaft := 0, fehlOderTotgeburten := 0, ernsteGefahr := .ja } = .zulaessig := by
  decide

/-- Hilfsfunktion: die drei Wertungen der PID-Lage ersetzen, die Zählungen bleiben. -/
def PidLage.mitWertungen (p : PidLage) (a b c : Wertung) : PidLage :=
  { p with genetischeUrsacheAnzunehmen := a, genetischeUrsacheWahrscheinlich := b, ernsteGefahr := c }

/-- Die PID-Lage als Eingabe: verfeinert, wenn nur die drei Wertungen verfeinert sind. -/
instance : Verfeinerbar PidLage :=
  ⟨fun p p' => ∃ a b c, p' = p.mitWertungen a b c ∧ Wertung.Verfeinert p.genetischeUrsacheAnzunehmen a ∧
      Wertung.Verfeinert p.genetischeUrsacheWahrscheinlich b ∧ Wertung.Verfeinert p.ernsteGefahr c,
   fun p => p.genetischeUrsacheAnzunehmen ≠ .offen ∧ p.genetischeUrsacheWahrscheinlich ≠ .offen ∧ p.ernsteGefahr ≠ .offen⟩

/-- Das PID-Ergebnis als flacher Typ mit dem Offen-Ausgang `PidErgebnis.offen`. -/
instance : Verfeinerbar PidErgebnis := Verfeinerbar.flach PidErgebnis.offen

/-- **Satz (Monotonie und Exaktheit, `pid`, Schnittstelle):** wie `pruefen_monoton_exakt`. -/
theorem pid_monoton_exakt : Monoton pid ∧ Exakt pid := by
  have hm : Monoton pidW := by
    rintro p _ ⟨a, b, c, rfl, ha, hb, hc⟩
    exact Wertung.oder_mono (Wertung.und_mono (Wertung.verfeinert_refl _) ha)
      (Wertung.oder_mono (Wertung.und_mono (Wertung.verfeinert_refl _) hb) hc)
  have he : Exakt pidW := by
    refine Grundlagen.WertungSchnittstelle.Exakt.entscheide
      (fun pos p => p.mitWertungen (entscheideWertung p.genetischeUrsacheAnzunehmen (Wertung.ofBool pos))
        (entscheideWertung p.genetischeUrsacheWahrscheinlich (Wertung.ofBool pos))
        (entscheideWertung p.ernsteGefahr (Wertung.ofBool pos))) ?_ ?_
    · intro pos p
      exact ⟨_, _, _, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
        Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
        Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
    · intro pos p
      simp only [pidW, PidLage.mitWertungen, Grundlagen.WertungSchnittstelle.entscheideWertung_oder,
        Grundlagen.WertungSchnittstelle.entscheideWertung_und, Grundlagen.WertungSchnittstelle.entscheideWertung_ofBool]
      rfl
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt PidErgebnis.offen pidW
    (fun _ => .zulaessig) (fun _ => .unzulaessig) (fun p => rfl) hm he
    (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)

/-! ## Samen und Eizellen dritter Personen (§ 3) -/

/-- Ergebnis für den Samen einer dritten Person (§ 3 Abs 2). -/
inductive Fremdsamen where
  /-- Eine der beiden Ausnahmen des § 3 Abs 2 trifft nach dem Wortlaut zu. -/
  | zulaessig
  /-- Die Konstellation ist im Wortlaut genannt, aber die Voraussetzung fehlt (Samen des Ehegatten oder Lebensgefährten ist
      fortpflanzungsfähig). -/
  | unzulaessig
  /-- Die Konstellation nennt der Wortlaut des § 3 Abs 2 nicht (zwei verheiratete Frauen; Frau und Mann in eingetragener
      Partnerschaft bei nicht fortpflanzungsfähigem Samen des Partners); ob die Ausnahme entsprechend gilt, entscheidet das Modell nicht. -/
  | nichtGenannt
  /-- § 2 Abs 1 fehlt (keine Ehe, eingetragene Partnerschaft oder Lebensgemeinschaft): Die Behandlung ist schon deshalb
      unzulässig; das steht fest. -/
  | keineBeziehung
  deriving DecidableEq, Repr

/-- § 3 Abs 2 (Wortlaut): Frau und Mann als Ehegatten oder Lebensgefährten bei nicht fortpflanzungsfähigem Samen des Mannes;
    zwei Frauen in eingetragener Partnerschaft oder Lebensgemeinschaft. -/
def fremdsamen (b : Beziehung) (p : Paarung) (samenPartnerFortpflanzungsfaehig : Bool) : Fremdsamen :=
  match p, b with
  | .frauUndMann, .ehe | .frauUndMann, .lebensgemeinschaft =>
      if samenPartnerFortpflanzungsfaehig then .unzulaessig else .zulaessig
  | .zweiFrauen, .eingetragenePartnerschaft | .zweiFrauen, .lebensgemeinschaft => .zulaessig
  | .frauUndMann, .eingetragenePartnerschaft =>
      -- Ist der Samen des eingetragenen Partners fortpflanzungsfähig, greift auch eine entsprechende Anwendung des
      -- § 3 Abs 2 nicht (er verlangt Unfruchtbarkeit): feststehend unzulässig, nicht offen.
      if samenPartnerFortpflanzungsfaehig then .unzulaessig else .nichtGenannt
  | _, .keine => .keineBeziehung
  | _, _ => .nichtGenannt

/-- **Satz (Wortlaut des § 3 Abs 2):** Für zwei verheiratete Frauen und für Frau und Mann in eingetragener Partnerschaft
    nennt § 3 Abs 2 keine Ausnahme; das Modell gibt `nichtGenannt` aus, nicht „unzulässig“. -/
theorem fremdsamen_ehe_zweier_frauen :
    fremdsamen .ehe .zweiFrauen false = .nichtGenannt ∧
    fremdsamen .eingetragenePartnerschaft .frauUndMann false = .nichtGenannt ∧
    fremdsamen .eingetragenePartnerschaft .zweiFrauen false = .zulaessig := by
  decide

/-- Nicht-Leerheit: Ehe und Lebensgemeinschaft aus Frau und Mann, Samen nicht fortpflanzungsfähig: zulässig;
    fortpflanzungsfähig: unzulässig; ohne Beziehung: `keineBeziehung` (feststehend, nicht `nichtGenannt`). -/
theorem fremdsamen_beispiele :
    fremdsamen .ehe .frauUndMann false = .zulaessig ∧ fremdsamen .ehe .frauUndMann true = .unzulaessig ∧
    fremdsamen .lebensgemeinschaft .frauUndMann false = .zulaessig ∧
    fremdsamen .lebensgemeinschaft .frauUndMann true = .unzulaessig ∧
    fremdsamen .keine .zweiFrauen false = .keineBeziehung ∧ fremdsamen .keine .frauUndMann false = .keineBeziehung ∧
    fremdsamen .eingetragenePartnerschaft .frauUndMann true = .unzulaessig := by
  decide

/-- **Satz:** Zwei Frauen brauchen in den genannten Beziehungen stets Samen einer dritten Person, und § 3 Abs 2 lässt ihn
    dort ohne weitere Voraussetzung zu (die Fortpflanzungsfähigkeit spielt keine Rolle). -/
theorem zwei_frauen_fremdsamen (b : Beziehung) (s : Bool)
    (hb : b = .eingetragenePartnerschaft ∨ b = .lebensgemeinschaft) : fremdsamen b .zweiFrauen s = .zulaessig := by
  rcases hb with rfl | rfl <;> rfl

/-- § 3 Abs 3: Eizellen einer dritten Person, wenn die eigenen nicht fortpflanzungsfähig sind und die Frau bei
    Behandlungsbeginn das 45. Lebensjahr noch nicht vollendet hat (Konvention `Grundlagen.Datum.vollendetAmAnfang`:
    vollendet mit dem Anfang des Geburtstags; **Lesart** für den Geburtstag selbst). -/
def eizellenDritterZulaessig (eigeneFortpflanzungsfaehig : Bool) (geburt behandlungsbeginn : Datum) : Bool :=
  !eigeneFortpflanzungsfaehig && !Datum.vollendetAmAnfang geburt behandlungsbeginn 45

/-- **Satz (Grenze des § 3 Abs 3, beidseitig):** Geboren am 10. 3. 1982: Behandlungsbeginn am 9. 3. 2027 (Tag vor dem
    45. Geburtstag) noch zulässig, am 10. 3. 2027 nicht mehr. -/
theorem eizellen_dritter_grenze :
    eizellenDritterZulaessig false ⟨1982, 3, 10⟩ ⟨2027, 3, 9⟩ = true ∧
    eizellenDritterZulaessig false ⟨1982, 3, 10⟩ ⟨2027, 3, 10⟩ = false := by
  decide

/-- Sind die eigenen Eizellen fortpflanzungsfähig, sind Eizellen Dritter nie zulässig, in jedem Alter. Ausgewiesen. -/
theorem eizellen_dritter_nur_ohne_eigene (g b : Datum) : eizellenDritterZulaessig true g b = false := rfl

/-- **Satz (Altersgrenze, alle Stichtage):** Wer zum Behandlungsbeginn das 45. Lebensjahr vollendet hat, bekommt keine
    Eizellen einer dritten Person, gleich ob die eigenen fortpflanzungsfähig sind. -/
theorem eizellen_dritter_ab_45_nie (e : Bool) (g b : Datum) (h : Datum.vollendetAmAnfang g b 45 = true) :
    eizellenDritterZulaessig e g b = false := by
  simp [eizellenDritterZulaessig, h]

/-! ## Ort der Behandlung (§ 4 Abs 2, § 11) -/

/-- Herkunft der Keimzellen, die verwendet werden. -/
inductive Herkunft where
  /-- Nur Samen und Eizellen des Paares (§ 3 Abs 1). -/
  | desPaares
  /-- Samen oder Eizellen einer dritten Person (§ 3 Abs 2 oder 3, § 11). -/
  | dritte
  deriving DecidableEq, Repr

/-- Wo die Behandlung stattfinden darf. -/
inductive Ort where
  /-- Nur in einer nach § 5 Abs 2 zugelassenen Krankenanstalt. -/
  | nurZugelasseneKrankenanstalt
  /-- Auch in der Ordinationsstätte eines Facharztes für Frauenheilkunde und Geburtshilfe (§ 4 Abs 2 zweiter Halbsatz). -/
  | auchOrdination
  deriving DecidableEq, Repr

/-- § 4 Abs 2 und § 11 Satz 1: Die Ordination kommt nur für die Methode der Z 1 mit dem Samen des Partners in Frage; mit
    Samen oder Eizellen Dritter immer die zugelassene Krankenanstalt. § 4 Abs 2 nennt den Samen „des Ehegatten oder
    Lebensgefährten“; für den eingetragenen Partner wendet das Modell die Bestimmung entsprechend an (**Analogie**, siehe
    Kopf). -/
def ort (m : Methode) (h : Herkunft) : Ort :=
  if m == .samenEinbringen && h == .desPaares then .auchOrdination
  else .nurZugelasseneKrankenanstalt

/-- **Satz:** Mit Keimzellen Dritter (§ 11) gibt es keine Ordination, bei jeder Methode. Ausgewiesen. -/
theorem dritte_nur_krankenanstalt (m : Methode) : ort m .dritte = .nurZugelasseneKrankenanstalt := by
  cases m <;> rfl

/-- **Satz:** Eine Vereinigung außerhalb des Körpers (Z 2, In-vitro-Fertilisation) gehört immer in die zugelassene
    Krankenanstalt. Ausgewiesen. -/
theorem ivf_nur_krankenanstalt (h : Herkunft) : ort .vereinigungAusserhalb h = .nurZugelasseneKrankenanstalt := by
  cases h <;> rfl

/-- Nicht-Leerheit: Insemination mit dem Samen des Partners auch in der Ordination, mit Samen eines Dritten nicht. -/
theorem ort_beispiel :
    ort .samenEinbringen .desPaares = .auchOrdination ∧ ort .samenEinbringen .dritte = .nurZugelasseneKrankenanstalt := by
  decide

/-! ## Anwendungen der allgemeinen Sätze auf Beispieldaten -/

/-- Beispiel: Lebensgemeinschaft aus Frau und Mann, Z 2 bejaht, Z 1 und Z 4 verneint. -/
def beispielInfektion : Lage :=
  { beziehung := .lebensgemeinschaft, paarung := .frauUndMann, beziehungAufrecht := true, zweckZulaessigePid := .nein,
    andereBehandlungenErfolglos := .nein, infektionsgefahr := .ja }

/-- `nach_tod_oder_trennung_unzulaessig`: Ehe aus Frau und Mann, der Mann ist gestorben, Z 1 bejaht. -/
example : pruefen { beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := false,
                    andereBehandlungenErfolglos := .ja } = .keineBeziehung :=
  nach_tod_oder_trennung_unzulaessig _ rfl

/-- `ohne_beziehung_unzulaessig`: eine alleinstehende Frau, Z 1 bejaht. -/
example : pruefen { beziehung := .keine, paarung := .frauUndMann, beziehungAufrecht := true,
                    andereBehandlungenErfolglos := .ja } = .keineBeziehung :=
  ohne_beziehung_unzulaessig _ rfl

/-- `zwei_frauen_ohne_wertung`: zwei Frauen in Lebensgemeinschaft, alle Wertungen offen. -/
example : pruefen { beziehung := .lebensgemeinschaft, paarung := .zweiFrauen, beziehungAufrecht := true } = .zulaessig :=
  zwei_frauen_ohne_wertung _ rfl (Or.inr rfl) rfl

/-- `frau_mann_braucht_wertung`: In `beispielInfektion` trägt die Wertung der Z 2 die Behandlung. -/
example : beispielInfektion.andereBehandlungenErfolglos = .ja ∨ beispielInfektion.infektionsgefahr = .ja :=
  frau_mann_braucht_wertung beispielInfektion rfl (by decide) (by decide)

/-- `pid_feststehend_unzulaessig`: zwei Übertragungen, eine Fehlgeburt, ernste Gefahr verneint, Z 1 und Z 2 offen. -/
example : pid { uebertragungenOhneSchwangerschaft := 2, fehlOderTotgeburten := 1, ernsteGefahr := .nein } = .unzulaessig :=
  pid_feststehend_unzulaessig _ (by decide) (by decide) rfl

/-- `pid_unter_drei_nur_z3`: Ist die Präimplantationsdiagnostik bei einer Übertragung und keiner Fehlgeburt zulässig, ist die
    ernste Gefahr der Z 3 bejaht. -/
example (p : PidLage) (h1 : p.uebertragungenOhneSchwangerschaft = 1) (h2 : p.fehlOderTotgeburten = 0)
    (h : pid p = .zulaessig) : p.ernsteGefahr = .ja :=
  pid_unter_drei_nur_z3 p (by omega) (by omega) h

/-- `zwei_frauen_fremdsamen`: eingetragene Partnerschaft, Samen „fortpflanzungsfähig“ eingesetzt. -/
example : fremdsamen .eingetragenePartnerschaft .zweiFrauen true = .zulaessig :=
  zwei_frauen_fremdsamen _ true (Or.inl rfl)

/-- `eizellen_dritter_ab_45_nie`: geboren am 10. 3. 1982, Behandlungsbeginn am 1. 6. 2027. -/
example : eizellenDritterZulaessig false ⟨1982, 3, 10⟩ ⟨2027, 6, 1⟩ = false :=
  eizellen_dritter_ab_45_nie false _ _ (by decide)

/-- `dritte_nur_krankenanstalt` und `ivf_nur_krankenanstalt` an je einer Methode. -/
example : ort .zellenEinbringen .dritte = .nurZugelasseneKrankenanstalt ∧
    ort .vereinigungAusserhalb .desPaares = .nurZugelasseneKrankenanstalt :=
  ⟨dritte_nur_krankenanstalt _, ivf_nur_krankenanstalt _⟩

/-! ## Entschiedene Eingaben (Schnittstelle, Issue #948)

Das sind Aussagen über das Modell, nicht über das Recht. -/

/-- Ist keine der vier Wertungen der Lage offen, ändert keine Verfeinerung die Lage
    (`Grundlagen.WertungSchnittstelle.EntschiedenMaximal`). -/
theorem lage_entschiedenMaximal : Grundlagen.WertungSchnittstelle.EntschiedenMaximal Lage := by
  refine ⟨fun l => ?_, fun l l' hl h => ?_⟩
  · exact ⟨_, _, _, _, rfl, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
      Wertung.verfeinert_refl _⟩
  obtain ⟨p, a, i, e, rfl, hp, ha, hi, he⟩ := h
  obtain ⟨dp, da, di, de⟩ := hl
  obtain rfl := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ dp hp
  obtain rfl := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ da ha
  obtain rfl := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ di hi
  obtain rfl := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ de he
  rfl

/-- Die Umkehrung dazu: Entschieden ist `Lage` genau dann, wenn keine Verfeinerung etwas ändert. Damit ist
    `Entschieden` nach beiden Seiten festgelegt. -/
theorem lage_entschieden_gdw (x : Lage) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden x ↔ ∀ y, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert x y → y = x := by
  refine ⟨fun h y hy => lage_entschiedenMaximal.2 x y h hy, fun h => ?_⟩
  have ne : ∀ {w : Wertung}, Grundlagen.WertungSchnittstelle.entscheideWertung w .ja = w → w ≠ .offen := by
    intro w hw ho; subst ho; exact absurd hw (by decide)
  have he := h (x.mitWertungen (Grundlagen.WertungSchnittstelle.entscheideWertung x.zweckZulaessigePid .ja) (Grundlagen.WertungSchnittstelle.entscheideWertung x.andereBehandlungenErfolglos .ja)
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.infektionsgefahr .ja) (Grundlagen.WertungSchnittstelle.entscheideWertung x.z3EntsprechendFuerEhe .ja))
    ⟨_, _, _, _, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
  exact ⟨ne (congrArg Lage.zweckZulaessigePid he), ne (congrArg Lage.andereBehandlungenErfolglos he),
    ne (congrArg Lage.infektionsgefahr he), ne (congrArg Lage.z3EntsprechendFuerEhe he)⟩

/-- Sind die vier Wertungen der Lage entschieden, ist auch die Zulässigkeit nach `pruefen` nicht offen. -/
theorem pruefen_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig pruefen :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig lage_entschiedenMaximal.2 pruefen_monoton_exakt.2

/-- Nicht-Leerheit: Eine Lage mit vier entschiedenen Wertungen. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
    ({ beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true, zweckZulaessigePid := .nein,
       andereBehandlungenErfolglos := .ja, infektionsgefahr := .nein, z3EntsprechendFuerEhe := .nein } : Lage) :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- Anwendung: An entschiedenen Daten ändert keine Verfeinerung etwas. -/
example (y : Lage) (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert
    ({
       beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true, zweckZulaessigePid := .nein,
       andereBehandlungenErfolglos := .ja, infektionsgefahr := .nein, z3EntsprechendFuerEhe := .nein } : Lage) y) :
    y = ({
       beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true, zweckZulaessigePid := .nein,
       andereBehandlungenErfolglos := .ja, infektionsgefahr := .nein, z3EntsprechendFuerEhe := .nein } : Lage) :=
  (lage_entschieden_gdw _).1 ⟨by decide, by decide, by decide, by decide⟩ y h

/-- Anwendung: Für entschiedene Daten ist das Ergebnis entschieden. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (pruefen
    ({
       beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true, zweckZulaessigePid := .nein,
       andereBehandlungenErfolglos := .ja, infektionsgefahr := .nein, z3EntsprechendFuerEhe := .nein } : Lage)) :=
  pruefen_vollstaendig _ ⟨by decide, by decide, by decide, by decide⟩

/-- Ist keine der drei Wertungen der Lage zur Präimplantationsdiagnostik offen, ändert keine Verfeinerung die Lage. -/
theorem pidLage_entschiedenMaximal : Grundlagen.WertungSchnittstelle.EntschiedenMaximal PidLage := by
  refine ⟨fun l => ?_, fun l l' hl h => ?_⟩
  · exact ⟨_, _, _, rfl, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩
  obtain ⟨a, b, c, rfl, ha, hb, hc⟩ := h
  obtain ⟨da, db, dc⟩ := hl
  obtain rfl := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ da ha
  obtain rfl := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ db hb
  obtain rfl := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ dc hc
  rfl

/-- Die Umkehrung dazu: Entschieden ist `PidLage` genau dann, wenn keine Verfeinerung etwas ändert. Damit ist
    `Entschieden` nach beiden Seiten festgelegt. -/
theorem pidLage_entschieden_gdw (x : PidLage) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden x ↔ ∀ y, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert x y → y = x := by
  refine ⟨fun h y hy => pidLage_entschiedenMaximal.2 x y h hy, fun h => ?_⟩
  have ne : ∀ {w : Wertung}, Grundlagen.WertungSchnittstelle.entscheideWertung w .ja = w → w ≠ .offen := by
    intro w hw ho; subst ho; exact absurd hw (by decide)
  have he := h (x.mitWertungen (Grundlagen.WertungSchnittstelle.entscheideWertung x.genetischeUrsacheAnzunehmen .ja) (Grundlagen.WertungSchnittstelle.entscheideWertung x.genetischeUrsacheWahrscheinlich .ja)
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.ernsteGefahr .ja))
    ⟨_, _, _, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
  exact ⟨ne (congrArg PidLage.genetischeUrsacheAnzunehmen he), ne (congrArg PidLage.genetischeUrsacheWahrscheinlich he),
    ne (congrArg PidLage.ernsteGefahr he)⟩

/-- Sind die drei Wertungen entschieden, ist auch das Ergebnis von `pid` nicht offen. -/
theorem pid_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig pid :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig pidLage_entschiedenMaximal.2 pid_monoton_exakt.2

/-- Nicht-Leerheit: Eine Lage zur Präimplantationsdiagnostik mit drei entschiedenen Wertungen. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
    ({ uebertragungenOhneSchwangerschaft := 3, fehlOderTotgeburten := 0, genetischeUrsacheAnzunehmen := .ja,
       genetischeUrsacheWahrscheinlich := .nein, ernsteGefahr := .nein } : PidLage) :=
  ⟨by decide, by decide, by decide⟩

/-- Anwendung: An entschiedenen Daten ändert keine Verfeinerung etwas. -/
example (y : PidLage) (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert
    ({
       uebertragungenOhneSchwangerschaft := 3, fehlOderTotgeburten := 0, genetischeUrsacheAnzunehmen := .ja,
       genetischeUrsacheWahrscheinlich := .nein, ernsteGefahr := .nein } : PidLage) y) :
    y = ({
       uebertragungenOhneSchwangerschaft := 3, fehlOderTotgeburten := 0, genetischeUrsacheAnzunehmen := .ja,
       genetischeUrsacheWahrscheinlich := .nein, ernsteGefahr := .nein } : PidLage) :=
  (pidLage_entschieden_gdw _).1 ⟨by decide, by decide, by decide⟩ y h

/-- Anwendung: Für entschiedene Daten ist das Ergebnis entschieden. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (pid
    ({
       uebertragungenOhneSchwangerschaft := 3, fehlOderTotgeburten := 0, genetischeUrsacheAnzunehmen := .ja,
       genetischeUrsacheWahrscheinlich := .nein, ernsteGefahr := .nein } : PidLage)) :=
  pid_vollstaendig _ ⟨by decide, by decide, by decide⟩

end AustrianLawLean.FMedG.Zulaessigkeit
