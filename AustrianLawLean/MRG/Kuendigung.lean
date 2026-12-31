import AustrianLawLean.Grundlagen.Wertung

/-!
# Kündigung durch den Vermieter: Gründe und Verfahren (§§ 30, 33 MRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. MRG § 30 (`NOR40026135`), § 33 (`NOR40105103`).
Gesetzesnummer 10002531.

Zitate:
* **§ 30 Abs 1 MRG:** „Der Vermieter kann nur aus wichtigen Gründen den Mietvertrag kündigen.“
* **§ 30 Abs 2 Z 1 MRG:** „Als ein wichtiger Grund ist es insbesondere anzusehen, wenn 1. der Mieter trotz
  einer nach dem Eintritt der Fälligkeit erfolgten Mahnung mit der Bezahlung des Mietzinses über die
  übliche oder ihm bisher zugestandene Frist hinaus, mindestens aber acht Tage im Rückstand ist;“
* **§ 30 Abs 2 Z 5 und 6 MRG:** „5. die vermieteten Wohnräume nach dem Tod des bisherigen Mieters nicht
  mehr einem dringenden Wohnbedürfnis eintrittsberechtigter Personen (§ 14 Abs. 3) dienen; 6. die
  vermietete Wohnung nicht zur Befriedigung des dringenden Wohnbedürfnisses des Mieters oder der
  eintrittsberechtigten Personen (§ 14 Abs. 3) regelmäßig verwendet wird, es sei denn, daß der Mieter zu
  Kur- oder Unterrichtszwecken oder aus beruflichen Gründen abwesend ist;“
* **§ 30 Abs 2 Z 8 MRG:** „8. der Vermieter die gemieteten Wohnräume für sich selbst oder für Verwandte in
  absteigender Linie dringend benötigt und ihm oder der Person, für die der Mietgegenstand benötigt wird,
  aus der Aufrechterhaltung des Mietvertrags ein unverhältnismäßig größerer Nachteil erwüchse als dem
  Mieter aus der Kündigung; die Abwägung der beiderseitigen Interessen entfällt, wenn es sich um eine vom
  Wohnungseigentümer nach Wohnungseigentumsbegründung vermietete Eigentumswohnung handelt;“
* **§ 30 Abs 2 Z 9 MRG:** „9. der Vermieter den Mietgegenstand für sich selbst oder für Verwandte in
  gerader Linie dringend benötigt und dem Mieter Ersatz beschaffen wird;“
* **§ 30 Abs 3 Satz 2 und 3 MRG:** „Überdies kann der Vermieter, der das Miethaus durch Rechtsgeschäft
  unter Lebenden erworben hat, aus dem Grund des Abs. 2 Z 8 nur kündigen, wenn zwischen dem Zeitpunkt der
  Erwerbung und dem Kündigungstermin mindestens zehn Jahre liegen. Ein Miteigentümer kann die
  Kündigungsgründe des Abs. 2 Z 8 bis 11 überdies nur geltend machen, wenn er wenigstens Eigentümer zur
  Hälfte ist.“
* **§ 33 Abs 1 MRG (Auszug):** „Mietverträge können vom Mieter gerichtlich oder schriftlich, vom Vermieter
  jedoch nur gerichtlich gekündigt werden. […] Der Vermieter hat in der Kündigung die Kündigungsgründe
  kurz anzuführen; andere Kündigungsgründe kann er in diesem Verfahren nicht mehr geltend machen. Werden
  gegen die Kündigung Einwendungen erhoben, so hat der Vermieter nachzuweisen, daß der von ihm
  geltend gemachte Kündigungsgrund gegeben ist.“
* **§ 33 Abs 2 Satz 1 MRG:** „Wenn ein Mieter, dem aus dem Grund des § 30 Abs. 2 Z 1 gekündigt wurde und
  den an dem Zahlungsrückstand kein grobes Verschulden trifft, vor Schluß der der Entscheidung des
  Gerichtes erster Instanz unmittelbar vorangehenden Verhandlung den geschuldeten Betrag entrichtet, so
  ist die Kündigung aufzuheben; der Mieter hat jedoch dem Vermieter die Kosten zu ersetzen, soweit ihn
  ohne seine Zahlung eine Kostenersatzpflicht getroffen hätte.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "MRG §30"` und `"MRG §33"` (Justiz).
* **Form der Kündigung durch den Mieter (E-Mail):** OGH 8 Ob 102/16g (28. 3. 2017) und OGH 8 Ob 74/24a
  (27. 2. 2025, Rz 32 bis 34), beide im Volltext gelesen am 26. Dezember 2026. Eine gewöhnliche E-Mail ohne
  elektronische Signatur genügt der Schriftform des § 33 Abs 1 MRG nicht: »Einfache, nicht mit elektronischer Signatur versehene E-Mails entsprechen mangels Unterschrift nicht dem Schriftformerfordernis des § 33 Abs 1 MRG«. Nach 8 Ob 74/24a
  genügen eine qualifiziert elektronisch signierte E-Mail (§ 4 Abs 1 SVG), ein unterschriebenes Telefax und, dort
  gleich gewertet, ein eingescannter unterschriebener Text per E-Mail. Das Modell unterscheidet nur
  gerichtlich, schriftlich (mit Unterschrift) und mündlich; eine gewöhnliche E-Mail ist nicht schriftlich.
* **OGH RS0042773** (`ECLI:AT:OGH0002:1993:RS0042773`): »Dem Rechtsanwender ist bei Beurteilung eines
  bestimmten Verhaltens als grobes Verschulden an der nicht rechtzeitigen Zahlung des Mietzinses ein
  gewisser Beurteilungsspielraum eingeräumt.« Das Modell führt das grobe Verschulden als Wertung
  (`Grundlagen.Wertung.Wertung`) in `ausgang`.
* **OGH RS0069316** (`ECLI:AT:OGH0002:1954:RS0069316`): Die Beweislast dafür, dass ein grobes Verschulden
  an der Nichtzahlung des Zinses nicht vorliege, trifft den Beklagten.
* **OGH RS0070310** (`ECLI:AT:OGH0002:1986:RS0070310`): Zum groben Verschulden bei Zahlungsverzug kann
  im Allgemeinen nur eine Verspätung von wenigen Tagen oder wegen vorübergehender Zahlungsschwierigkeiten
  toleriert werden.
* **OGH RS0107946** (`ECLI:AT:OGH0002:1997:RS0107946`): Die Erklärung des Vermieters, den Vertrag
  aufzuheben, wird rückwirkend unwirksam, wenn der Mieter einen nicht durch grobes Verschulden
  entstandenen qualifizierten Mietzinsrückstand bis zu dem in § 33 Abs 2 MRG angeführten Zeitpunkt
  entrichtet.
* **OGH RS0070380** (`ECLI:AT:OGH0002:1988:RS0070380`): Der nach § 33 Abs 2 MRG geschuldete Betrag
  umfasst alle bis zur Beschlussfassung fällig gewordenen Beträge, nicht nur den schon geltend gemachten
  Rückstand.
* **OGH RS0070441** (`ECLI:AT:OGH0002:1988:RS0070441`): »Vor der Urteilsfällung muß die Rechtskraft des Beschlusses nach § 33 Abs 2 MRG abgewartet werden.«
* **OGH RS0111942** (`ECLI:AT:OGH0002:1999:RS0111942`): Bei Räumungs- und Zahlungsklage ist über den behaupteten Rückstand zwingend mit Teilurteil zu entscheiden.
* **OGH RS0103727** (`ECLI:AT:OGH0002:1996:RS0103727`): Fehlt es an eintrittsberechtigten Personen, kann
  der Vermieter gemäß § 30 Abs 2 Z 5 MRG kündigen; der Mietvertrag besteht bis zur Kündigung fort.
* **OGH RS0070752** (`ECLI:AT:OGH0002:1991:RS0070752`): Der nach Z 13 im Mietvertrag angegebene Umstand
  muss bestimmt bezeichnet, für den Vermieter objektiv bedeutsam und den sonst in § 30 Abs 2 angeführten
  Gründen ähnlich sein (Z 13 ist im Modell nur über `weitere` abgebildet).

## Spannungen

### Zehnjahressperre beim Eigenbedarf

**Art:** Einschränkung.
**Wortlaut:** § 30 Abs 3 Satz 2 sperrt die Kündigung nach Z 8 ohne Ausnahme zehn Jahre nach dem Erwerb durch Rechtsgeschäft unter Lebenden.
**Rechtsprechung:** OGH RS0118679 (`ECLI:AT:OGH0002:2004:RS0118679`, 8 Ob 75/20t, im Volltext gelesen am 29. Dezember 2026): Die Sperre gilt nicht, wenn schon der Rechtsvorgänger denselben Eigenbedarf hätte geltend machen können; bei Erwerb von Todes wegen wird dessen Besitzzeit angerechnet.
**Modell:** rechnet den Wortlaut (`liegtVor`); die Ausnahme ist nicht modelliert und steht im Entscheidungsbaum als ‚offen‘.

## Befunde

* **Der Zahlungsrückstand (Z 1) braucht Mahnung, acht Tage und mehr als die übliche Frist:** Unter
  acht Tagen Rückstand ist es nie ein Kündigungsgrund (`rueckstand_unter_acht_tage_kein_grund`).
* **Zahlen rettet nur bei Z 1 und ohne grobes Verschulden:** Wer vor Schluss der Verhandlung erster
  Instanz zahlt, hebt die Kündigung auf, sofern sie nur auf Z 1 gestützt ist und kein grobes Verschulden
  vorliegt (`zahlung_hebt_zinsrueckstandskuendigung_auf`); bei grobem Verschulden bleibt sie wirksam
  (`grobes_verschulden_zahlung_hilft_nicht`), bei offenem grobem Verschulden liefert das Modell
  `Ausgang.grobesVerschuldenOffen`.
* **Nachzahlen rettet nur vollständig, rechtzeitig und ohne grobes Verschulden:** Bei der Kündigung wegen Rückstands
  braucht es außerdem rechtzeitige Einwendungen; bei der Räumungsklage nach § 1118 ABGB gilt dasselbe (`nachzahlung_grenzen`,
  `nachzahlung_wie_ausgang`).
* **Nachgeschobene Gründe zählen nicht:** Nur in der Kündigung angeführte Gründe tragen sie
  (`nur_angefuehrte_gruende_tragen`).
* **Der Vermieter kann nie formlos kündigen:** Er kündigt nur gerichtlich, der Mieter auch schriftlich
  (`vermieter_nur_gerichtlich`).
* **Eigenbedarf nach Z 8 ist nach Kauf des Hauses zehn Jahre gesperrt:** Wer das Miethaus durch
  Rechtsgeschäft unter Lebenden erworben hat, kann Z 8 erst zehn Jahre nach dem Erwerb geltend machen
  (`eigenbedarf_z8_erst_nach_zehn_jahren`, unabhängig von offenen Eigenbedarfswertungen); Z 9 trifft die
  Sperre nicht (Wortlaut: „aus dem Grund des Abs. 2 Z 8“; `beispiel_z9_nicht_gesperrt`), verlangt aber
  Ersatz (`z9_ohne_ersatz_kein_grund`). Miteigentümer unter der Hälfte können beide nicht geltend machen
  (`miteigentuemer_unter_haelfte_kein_eigenbedarf`).
* **Bei der vermieteten Eigentumswohnung entfällt die Interessenabwägung:** Nach Wohnungseigentums-
  begründung vom Wohnungseigentümer vermietet: dringender Eigenbedarf reicht für Z 8, ohne Abwägung mit
  dem Nachteil des Mieters (`eigentumswohnung_ohne_interessenabwaegung`, auch bei offenem
  `unverhaeltnismaessigGroessererNachteil`).

## Wertungen (AP 177)

Die sieben Wertungsfelder in `Eigenbedarf` und `Lage` sowie der Parameter `grobesVerschulden` in `ausgang`
haben den Typ `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`), in den Strukturen mit Voreinstellung
`offen`: `Eigenbedarf.dringend` (§ 30 Abs 2 Z 8, Z 9), `Eigenbedarf.unverhaeltnismaessigGroessererNachteil`
(Z 8), `Lage.erheblichNachteiligerGebrauch` (Z 3), `Lage.benoetigtInNaherZeit` (Z 4: „ganz weitergegeben
hat und ihn offenbar in naher Zeit nicht für sich oder die eintrittsberechtigten Personen (§ 14 Abs. 3)
dringend benötigt“; `.nein` bedeutet, der Mieter benötigt die Wohnung offenbar in naher Zeit nicht für sich
oder die eintrittsberechtigten Personen (§ 14 Abs. 3) dringend, `.ja` bedeutet, dies ist nicht offenbar),
`Lage.unverhaeltnismaessigHoheGegenleistung` (Z 4),
`Lage.dientEintrittsberechtigten` (Z 5: „nach dem Tod des bisherigen Mieters nicht mehr einem dringenden
Wohnbedürfnis eintrittsberechtigter Personen (§ 14 Abs. 3) dienen“),
`Lage.regelmaessigVerwendet` (Z 6: „zur Befriedigung des dringenden Wohnbedürfnisses … regelmäßig
verwendet“) und `grobesVerschulden` in `ausgang` (§ 33 Abs 2, RS0042773).

`liegtVor` und `wichtigerGrund` liefern `Grundlagen.Wertung.Wertung` (Kleene-Verknüpfungen). `ausgang`
wertet nur die angeführten Gründe (§ 33 Abs 1 Satz 3) aus und liefert eigene Offen-Ausgänge
(`kuendigungsgrundOffen`, `grobesVerschuldenOffen`, `kuendigungsgrundUndVerschuldenOffen`), sobald das
Ergebnis von einer noch offenen Wertung abhängt; stehen die tragenden Tatsachen schon fest (etwa fehlende
Mahnung bei ausschließlicher Z 1, oder Z 1 ohne Zahlung), entscheidet `ausgang` unabhängig von offenen
Wertungen (`liegtVor_mono`, `liegtVor_bestimmt_bleibt`, `wichtigerGrund_mono`,
`wichtigerGrund_bestimmt_bleibt`, `ausgang_bestimmt_bleibt`).

**Verbleibende `Bool`- und sonstige Tatsachen-Voreinstellungen und ihre Richtung:**
* `Eigenbedarf.person : Bedarfsperson := .vermieterSelbst` (Tatsachenparameter zu § 30 Abs 2 Z 8, Z 9;
  Voreinstellung `.vermieterSelbst` = permissiv für den Vermieter, eigener Bedarf des Vermieters angenommen).
* `Eigenbedarf.jahreSeitErwerbUnterLebenden : Option Nat := none` (Tatsachenparameter zu § 30 Abs 3 Satz 2;
  Voreinstellung `none` = permissiv für den Vermieter, kein Erwerb unter Lebenden und daher keine
  Zehnjahressperre für Z 8 angenommen).
* `Eigenbedarf.eigentumswohnungNachBegruendung : Bool := false` (Tatsachenparameter zu § 30 Abs 2 Z 8
  Halbsatz 2; Voreinstellung `false` = streng gegen den Vermieter, Interessenabwägung entfällt nicht).
* `Eigenbedarf.ersatzWirdBeschafft : Bool := false` (Tatsachenparameter zu § 30 Abs 2 Z 9; Voreinstellung
  `false` = streng gegen den Vermieter, kein Ersatz, Z 9 greift nicht).
* `Eigenbedarf.mindestensHaelfteEigentum : Bool := true` (Tatsachenparameter zu § 30 Abs 3 Satz 3;
  Voreinstellung `true` = permissiv für den Vermieter, Alleineigentümer oder mindestens Hälfteeigentümer
  angenommen).
* `Lage.mahnungNachFaelligkeit : Bool := false` (Tatsachen- und Verfahrensparameter zu § 30 Abs 2 Z 1;
  Voreinstellung `false` = streng gegen den Vermieter, keine Mahnung, Z 1 greift nicht).
* `Lage.ganzWeitergegeben : Bool := false` (Tatsachenparameter zu § 30 Abs 2 Z 4 Fall 1; Voreinstellung
  `false` = streng gegen den Vermieter, keine gänzliche Weitergabe).
* `Lage.mieterVerstorben : Bool := false` (Tatsachenparameter zu § 30 Abs 2 Z 5; Voreinstellung `false`
  = streng gegen den Vermieter, Mieter lebt, Z 5 greift nicht).
* `Lage.abwesendKurUnterrichtBeruf : Bool := false` (Tatsachenparameter zu § 30 Abs 2 Z 6 Halbsatz 2;
  Voreinstellung `false` = streng gegen den Mieter, kein privilegierter Abwesenheitsgrund angenommen).
* `Lage.weitere : List Grund := []` (Tatsachenparameter für Z 2, 7, 10 bis 16; Voreinstellung `[]` = streng
  gegen den Vermieter, kein weiterer Grund liegt vor).
* Pflichtparameter ohne Voreinstellung: `ausgang` (`zahltVorSchluss`).

## Nicht modelliert

* Die Gründe Z 2, 7, 10 bis 16 (nur als Parameter `weitere`, Z 10 und 11 mit der Miteigentümerregel),
  die inhaltliche Ausfüllung von „dringend benötigt“, „unverhältnismäßig größerer Nachteil“, „erheblich
  nachteiligen Gebrauch“ (Z 3), Geringfügigkeit und Zurechnung fremden Verhaltens (Wertungsparameter).
* Die Befristung (§ 29 MRG, siehe `MRG.Mietvertrag`) und die Kündigung durch den Mieter über die Form
  hinaus, Kündigungstermine und -fristen (§ 560 ZPO, § 33 Abs 1 Satz 2), Räumung, Wiedereinsetzung.
* Das Gericht prüft Z 8 und Z 9 und die Abwägung im Einzelfall; das Modell zeigt nur den Rahmen des
  Gesetzes. Die Beweislast (§ 33 Abs 1 letzter Satz; RS0069316) ist nicht gesondert modelliert.
* Die Kostenentscheidung und der Beschluss über die strittige Höhe (§ 33 Abs 2 Satz 2) als Verfahren; die Zustimmung zur
  Standardverbesserung bei Z 16 (§ 33 Abs 3 erster Fall).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 33 MRG (Kündigungsgründe, Verfahren, Nachzahlung), OGH RS0042773, RS0107946 | `nachzahlung_wie_ausgang`, `eigenbedarf_z8_erst_nach_zehn_jahren`, `miteigentuemer_unter_haelfte_kein_eigenbedarf`, `zahlung_hebt_zinsrueckstandskuendigung_auf`, `nur_angefuehrte_gruende_tragen`, `liegtVor_bestimmt_bleibt`, `wichtigerGrund_bestimmt_bleibt`, `ausgang_bestimmt_bleibt` (verbleibende Tatsachen-Voreinstellungen: `MRG.Kuendigung.Eigenbedarf.mindestensHaelfteEigentum` `true`, `MRG.Kuendigung.Eigenbedarf.person` `.vermieterSelbst` und `MRG.Kuendigung.Eigenbedarf.jahreSeitErwerbUnterLebenden` `none` = permissiv für Vermieter; `MRG.Kuendigung.Eigenbedarf.eigentumswohnungNachBegruendung`, `MRG.Kuendigung.Eigenbedarf.ersatzWirdBeschafft`, `MRG.Kuendigung.Lage.mahnungNachFaelligkeit`, `MRG.Kuendigung.Lage.ganzWeitergegeben`, `MRG.Kuendigung.Lage.mieterVerstorben` `false` sowie `MRG.Kuendigung.Lage.weitere` `[]` = streng gegen Vermieter; `MRG.Kuendigung.Lage.abwesendKurUnterrichtBeruf` `false` = streng gegen Mieter)

namespace AustrianLawLean.MRG.Kuendigung

/-- Die 16 Kündigungsgründe des § 30 Abs 2 MRG (Z 1 bis 16). -/
inductive Grund
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z8 | z9 | z10 | z11 | z12 | z13 | z14 | z15 | z16
  deriving DecidableEq, Repr

/-- Alle sechzehn Gründe. -/
def Grund.alle : List Grund :=
  [.z1, .z2, .z3, .z4, .z5, .z6, .z7, .z8, .z9, .z10, .z11, .z12, .z13, .z14, .z15, .z16]

/-- Für wen der Vermieter die Wohnung benötigt (Z 8, Z 9). -/
inductive Bedarfsperson
  /-- Der Vermieter selbst. -/
  | vermieterSelbst
  /-- Verwandte des Vermieters in absteigender Linie (Kinder, Enkel). -/
  | verwandteAbsteigend
  /-- Verwandte des Vermieters in aufsteigender Linie (Eltern, Großeltern). -/
  | verwandteAufsteigend
  /-- Andere (Geschwister, Lebensgefährte, Dritte): nicht erfasst. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Angaben zum Eigenbedarf (§ 30 Abs 2 Z 8 und 9, Abs 3 Satz 2 und 3 MRG). Die beiden Wertungen
    (`dringend`, `unverhaeltnismaessigGroessererNachteil`) sind `Grundlagen.Wertung.Wertung` mit
    Voreinstellung `offen`; die Tatsachen-Voreinstellungen beschreiben einen Alleineigentümer ohne Erwerb
    unter Lebenden, ohne Eigentumswohnung nach Begründung und ohne Ersatzbeschaffung. -/
structure Eigenbedarf where
  person : Bedarfsperson := .vermieterSelbst
  /-- Der Vermieter benötigt die Wohnung für die Person dringend (Wertung, Voreinstellung `offen`). -/
  dringend : Grundlagen.Wertung.Wertung := .offen
  /-- Z 8: Aus der Aufrechterhaltung des Mietvertrags erwüchse dem Vermieter oder der Person ein
      unverhältnismäßig größerer Nachteil als dem Mieter aus der Kündigung (Wertung, Voreinstellung
      `offen`). -/
  unverhaeltnismaessigGroessererNachteil : Grundlagen.Wertung.Wertung := .offen
  /-- Z 8 Halbsatz 2: vom Wohnungseigentümer nach Wohnungseigentumsbegründung vermietete
      Eigentumswohnung (Tatsachenparameter, Voreinstellung `false` = streng gegen den Vermieter). -/
  eigentumswohnungNachBegruendung : Bool := false
  /-- Z 9: Dem Mieter wird Ersatz beschafft (Tatsachenparameter, Voreinstellung `false` = streng gegen den
      Vermieter). -/
  ersatzWirdBeschafft : Bool := false
  /-- Abs 3 Satz 2: Jahre zwischen dem Erwerb des Miethauses durch Rechtsgeschäft unter Lebenden und
      dem Kündigungstermin (`none`: nicht so erworben, etwa durch Erbschaft). -/
  jahreSeitErwerbUnterLebenden : Option Nat := none
  /-- Abs 3 Satz 3: Der Vermieter ist Alleineigentümer oder wenigstens Eigentümer zur Hälfte
      (Tatsachenparameter, Voreinstellung `true` = permissiv für den Vermieter). -/
  mindestensHaelfteEigentum : Bool := true
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Eigenbedarf`: `e'` verfeinert `e`, wenn beide Wertungen verfeinert werden
    und alle Tatsachenfelder gleich bleiben. -/
def Eigenbedarf.Verfeinert (e e' : Eigenbedarf) : Prop :=
  e.person = e'.person ∧
  Grundlagen.Wertung.Wertung.Verfeinert e.dringend e'.dringend ∧
  Grundlagen.Wertung.Wertung.Verfeinert e.unverhaeltnismaessigGroessererNachteil
    e'.unverhaeltnismaessigGroessererNachteil ∧
  e.eigentumswohnungNachBegruendung = e'.eigentumswohnungNachBegruendung ∧
  e.ersatzWirdBeschafft = e'.ersatzWirdBeschafft ∧
  e.jahreSeitErwerbUnterLebenden = e'.jahreSeitErwerbUnterLebenden ∧
  e.mindestensHaelfteEigentum = e'.mindestensHaelfteEigentum

/-- Die erheblichen Tatsachen und Wertungen zu den Kündigungsgründen, die das Modell auswertet. Keine
    Wertung hat eine entscheidende Voreinstellung (alle Wertungsfelder sind `Grundlagen.Wertung.Wertung`
    mit Voreinstellung `offen`); die Tatsachen-Voreinstellungen entscheiden mit. -/
structure Lage where
  /-- Z 1: Mahnung nach Eintritt der Fälligkeit (Tatsachenparameter, Voreinstellung `false` = streng gegen
      den Vermieter). -/
  mahnungNachFaelligkeit : Bool := false
  /-- Z 1: Tage des Rückstands. -/
  rueckstandTage : Nat := 0
  /-- Z 1: Übliche oder bisher zugestandene Zahlungsfrist in Tagen. -/
  ueblicheFristTage : Nat := 0
  /-- Z 3: Erheblich nachteiliger Gebrauch, nicht geringfügig (Wertung, Voreinstellung `offen`). -/
  erheblichNachteiligerGebrauch : Grundlagen.Wertung.Wertung := .offen
  /-- Z 4: Mietgegenstand ganz weitergegeben (Tatsachenparameter, Voreinstellung `false` = streng gegen
      den Vermieter). -/
  ganzWeitergegeben : Bool := false
  /-- Z 4 („ganz weitergegeben hat und ihn offenbar in naher Zeit nicht für sich oder die
      eintrittsberechtigten Personen (§ 14 Abs. 3) dringend benötigt“): `.nein` bedeutet, der Mieter benötigt
      die Wohnung „offenbar in naher Zeit nicht für sich oder die eintrittsberechtigten Personen (§ 14
      Abs. 3) dringend“; `.ja` bedeutet, dies ist nicht offenbar (Wertung, Voreinstellung `offen`). -/
  benoetigtInNaherZeit : Grundlagen.Wertung.Wertung := .offen
  /-- Z 4: Überlassung an Dritte gegen unverhältnismäßig hohe Gegenleistung (Wertung, Voreinstellung
      `offen`). -/
  unverhaeltnismaessigHoheGegenleistung : Grundlagen.Wertung.Wertung := .offen
  /-- Z 5: Der Mieter ist gestorben (Tatsachenparameter, Voreinstellung `false` = streng gegen den
      Vermieter). -/
  mieterVerstorben : Bool := false
  /-- Z 5: Die Räume dienen dem dringenden Wohnbedürfnis eintrittsberechtigter Personen (Wertung,
      Voreinstellung `offen`). -/
  dientEintrittsberechtigten : Grundlagen.Wertung.Wertung := .offen
  /-- Z 6: Die Wohnung wird regelmäßig zur Befriedigung des dringenden Wohnbedürfnisses verwendet
      (Wertung, Voreinstellung `offen`). -/
  regelmaessigVerwendet : Grundlagen.Wertung.Wertung := .offen
  /-- Z 6: Der Mieter ist zu Kur- oder Unterrichtszwecken oder aus beruflichen Gründen abwesend
      (Tatsachenparameter, Voreinstellung `false` = streng gegen den Mieter). -/
  abwesendKurUnterrichtBeruf : Bool := false
  /-- Z 8, Z 9: Eigenbedarf. -/
  eigenbedarf : Eigenbedarf := {}
  /-- Weitere Gründe, die nach den Feststellungen vorliegen (Z 2, 7, 10 bis 16; Parameter). -/
  weitere : List Grund := []
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Lage`: `l'` verfeinert `l`, wenn alle Wertungen (samt `Eigenbedarf`)
    verfeinert werden und alle Tatsachenfelder gleich bleiben. -/
def Lage.Verfeinert (l l' : Lage) : Prop :=
  l.mahnungNachFaelligkeit = l'.mahnungNachFaelligkeit ∧
  l.rueckstandTage = l'.rueckstandTage ∧
  l.ueblicheFristTage = l'.ueblicheFristTage ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.erheblichNachteiligerGebrauch l'.erheblichNachteiligerGebrauch ∧
  l.ganzWeitergegeben = l'.ganzWeitergegeben ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.benoetigtInNaherZeit l'.benoetigtInNaherZeit ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.unverhaeltnismaessigHoheGegenleistung
    l'.unverhaeltnismaessigHoheGegenleistung ∧
  l.mieterVerstorben = l'.mieterVerstorben ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.dientEintrittsberechtigten l'.dientEintrittsberechtigten ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.regelmaessigVerwendet l'.regelmaessigVerwendet ∧
  l.abwesendKurUnterrichtBeruf = l'.abwesendKurUnterrichtBeruf ∧
  l.eigenbedarf.Verfeinert l'.eigenbedarf ∧
  l.weitere = l'.weitere

/-- Abs 3 Satz 2: Ist die Zehnjahressperre für Z 8 erfüllt (oder gilt sie nicht)? -/
def zehnJahreErfuellt (e : Eigenbedarf) : Bool :=
  match e.jahreSeitErwerbUnterLebenden with
  | none => true
  | some j => 10 ≤ j

/-- § 30 Abs 2 MRG: Liegt der Kündigungsgrund `g` vor (`Grundlagen.Wertung.Wertung`)? Z 1, 3, 4, 5, 6, 8
    und 9 werden nach den Merkmalen des Gesetzes per Kleene-Verknüpfung berechnet (mit Abs 3 Satz 2 und 3);
    die übrigen Gründe stehen in `weitere`, Z 10 und 11 zusätzlich mit der Miteigentümerregel des Abs 3
    Satz 3. Richtungsrelevante Tatsachen-Voreinstellungen: zugunsten des Vermieters bzw. gegen den Mieter
    wirken `mindestensHaelfteEigentum := true`, `abwesendKurUnterrichtBeruf := false`,
    `person := .vermieterSelbst` und `jahreSeitErwerbUnterLebenden := none`; in die andere Richtung (streng
    gegen den Vermieter) wirken `eigentumswohnungNachBegruendung := false`, `ersatzWirdBeschafft := false`,
    `mahnungNachFaelligkeit := false`, `ganzWeitergegeben := false`, `mieterVerstorben := false` und
    `weitere := []`. -/
def liegtVor (l : Lage) (g : Grund) : Grundlagen.Wertung.Wertung :=
  match g with
  | .z1 => Grundlagen.Wertung.Wertung.ofBool
      (l.mahnungNachFaelligkeit && 8 ≤ l.rueckstandTage && l.ueblicheFristTage < l.rueckstandTage)
  | .z3 => l.erheblichNachteiligerGebrauch
  | .z4 =>
      Grundlagen.Wertung.Wertung.oder
        (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool l.ganzWeitergegeben)
          (Grundlagen.Wertung.Wertung.nicht l.benoetigtInNaherZeit))
        l.unverhaeltnismaessigHoheGegenleistung
  | .z5 =>
      Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool l.mieterVerstorben)
        (Grundlagen.Wertung.Wertung.nicht l.dientEintrittsberechtigten)
  | .z6 =>
      Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.nicht l.regelmaessigVerwendet)
        (Grundlagen.Wertung.Wertung.ofBool (!l.abwesendKurUnterrichtBeruf))
  | .z8 =>
      Grundlagen.Wertung.Wertung.und l.eigenbedarf.dringend
        (Grundlagen.Wertung.Wertung.und
          (Grundlagen.Wertung.Wertung.ofBool
            (l.eigenbedarf.person == .vermieterSelbst || l.eigenbedarf.person == .verwandteAbsteigend))
          (Grundlagen.Wertung.Wertung.und
            (Grundlagen.Wertung.Wertung.oder l.eigenbedarf.unverhaeltnismaessigGroessererNachteil
              (Grundlagen.Wertung.Wertung.ofBool l.eigenbedarf.eigentumswohnungNachBegruendung))
            (Grundlagen.Wertung.Wertung.ofBool
              (zehnJahreErfuellt l.eigenbedarf && l.eigenbedarf.mindestensHaelfteEigentum))))
  | .z9 =>
      Grundlagen.Wertung.Wertung.und l.eigenbedarf.dringend
        (Grundlagen.Wertung.Wertung.ofBool
          ((l.eigenbedarf.person == .vermieterSelbst || l.eigenbedarf.person == .verwandteAbsteigend ||
            l.eigenbedarf.person == .verwandteAufsteigend) &&
           l.eigenbedarf.ersatzWirdBeschafft && l.eigenbedarf.mindestensHaelfteEigentum))
  | .z10 => Grundlagen.Wertung.Wertung.ofBool
      (decide (Grund.z10 ∈ l.weitere) && l.eigenbedarf.mindestensHaelfteEigentum)
  | .z11 => Grundlagen.Wertung.Wertung.ofBool
      (decide (Grund.z11 ∈ l.weitere) && l.eigenbedarf.mindestensHaelfteEigentum)
  | g => Grundlagen.Wertung.Wertung.ofBool (decide (g ∈ l.weitere))

/-- **Satz (Monotonie von `liegtVor`, AP 177):** Verfeinerung der Lage verfeinert das Ergebnis für jeden
    Kündigungsgrund `g`. -/
theorem liegtVor_mono {l l' : Lage} (h : l.Verfeinert l') (g : Grund) :
    Grundlagen.Wertung.Wertung.Verfeinert (liegtVor l g) (liegtVor l' g) := by
  obtain ⟨hm, hr, hu, hz3, hgw, hbn, hgl, hmv, hde, hrv, hab, he, hw⟩ := h
  obtain ⟨hp, hdr, hna, hew, her, hj, hmh⟩ := he
  cases g <;> simp only [liegtVor, zehnJahreErfuellt, hm, hr, hu, hgw, hmv, hab, hp, hew, her, hj, hmh, hw]
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact hz3
  · exact Grundlagen.Wertung.Wertung.oder_mono
      (Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
        (Grundlagen.Wertung.Wertung.nicht_mono hbn)) hgl
  · exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
      (Grundlagen.Wertung.Wertung.nicht_mono hde)
  · exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.nicht_mono hrv)
      (Grundlagen.Wertung.Wertung.verfeinert_refl _)
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.und_mono hdr
      (Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
        (Grundlagen.Wertung.Wertung.und_mono
          (Grundlagen.Wertung.Wertung.oder_mono hna (Grundlagen.Wertung.Wertung.verfeinert_refl _))
          (Grundlagen.Wertung.Wertung.verfeinert_refl _)))
  · exact Grundlagen.Wertung.Wertung.und_mono hdr (Grundlagen.Wertung.Wertung.verfeinert_refl _)
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- **Satz (bestimmt bleibt bestimmt, `liegtVor`, AP 177):** Steht für einen Grund `g` schon `ja` oder
    `nein` fest, bleibt das Ergebnis bei jeder Verfeinerung der Lage gleich. -/
theorem liegtVor_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l') (g : Grund)
    (hb : liegtVor l g ≠ .offen) : liegtVor l' g = liegtVor l g :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (liegtVor_mono h g) hb).symm

/-- Hilfssatz: Monotonie eines Kleene-„oder“-Folds über eine Liste. -/
private theorem foldl_oder_mono {α : Type} (f g : α → Grundlagen.Wertung.Wertung)
    (hf : ∀ x, Grundlagen.Wertung.Wertung.Verfeinert (f x) (g x)) :
    ∀ (xs : List α) (a b : Grundlagen.Wertung.Wertung),
      Grundlagen.Wertung.Wertung.Verfeinert a b →
      Grundlagen.Wertung.Wertung.Verfeinert
        (xs.foldl (fun acc x => Grundlagen.Wertung.Wertung.oder acc (f x)) a)
        (xs.foldl (fun acc x => Grundlagen.Wertung.Wertung.oder acc (g x)) b)
  | [], _, _, hab => hab
  | x :: xs, _, _, hab =>
      foldl_oder_mono f g hf xs _ _ (Grundlagen.Wertung.Wertung.oder_mono hab (hf x))

/-- § 30 Abs 2 Z 4 Satz 2 MRG: Die teilweise Weitergabe einer Wohnung kommt der gänzlichen gleich, wenn die nicht
    weitergegebenen Teile nicht regelmäßig dem Wohnbedürfnis des Mieters oder der Eintrittsberechtigten dienen. Ergebnis ist
    die Eingabe `ganzWeitergegeben` für Z 4. -/
def weitergabeGilt30Z4 (ganz teilweise : Bool) (restRegelmaessigVerwendet : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.ofBool ganz)
    (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool teilweise)
      (Grundlagen.Wertung.Wertung.nicht restRegelmaessigVerwendet))

/-- **Satz:** Ganze Weitergabe zählt immer; eine teilweise nur, wenn der Rest nicht regelmäßig dem Wohnen dient. -/
theorem teilweise_weitergabe_gleich_ganz (w : Grundlagen.Wertung.Wertung) :
    weitergabeGilt30Z4 true false w = .ja ∧ weitergabeGilt30Z4 false false w = .nein ∧
    weitergabeGilt30Z4 false true .nein = .ja ∧ weitergabeGilt30Z4 false true .ja = .nein ∧
    weitergabeGilt30Z4 false true .offen = .offen := by cases w <;> decide

/-- § 30 Abs 1 und 2 MRG: Alle Gründe, deren Vorliegen feststeht (`liegtVor l g = ja`). Offene Gründe
    stehen in `offeneGruende`. -/
def feststehendeGruende (l : Lage) : List Grund :=
  Grund.alle.filter (fun g => liegtVor l g == .ja)

/-- § 30 Abs 1 und 2 MRG: Alle Gründe, deren Vorliegen an einer noch nicht entschiedenen Wertung hängt
    (`liegtVor l g = offen`). -/
def offeneGruende (l : Lage) : List Grund :=
  Grund.alle.filter (fun g => liegtVor l g == .offen)

/-- § 30 Abs 1 MRG: Gibt es einen wichtigen Grund (`Grundlagen.Wertung.Wertung`, Kleene-„oder“ über alle
    sechzehn Gründe)? `nein`: keiner der sechzehn Gründe; Z 2, 7, 10 bis 16 nur aus `weitere` (fehlend heißt
    `nein`); Abs 2 zählt „insbesondere“ auf, sonstige wichtige Gründe nach Abs 1 sind nicht modelliert. -/
def wichtigerGrund (l : Lage) : Grundlagen.Wertung.Wertung :=
  Grund.alle.foldl (fun acc g => Grundlagen.Wertung.Wertung.oder acc (liegtVor l g)) .nein

/-- **Satz (Monotonie von `wichtigerGrund`, AP 177).** -/
theorem wichtigerGrund_mono {l l' : Lage} (h : l.Verfeinert l') :
    Grundlagen.Wertung.Wertung.Verfeinert (wichtigerGrund l) (wichtigerGrund l') :=
  foldl_oder_mono (liegtVor l) (liegtVor l') (liegtVor_mono h) Grund.alle .nein .nein
    (Grundlagen.Wertung.Wertung.verfeinert_refl _)

/-- **Satz (bestimmt bleibt bestimmt, `wichtigerGrund`, AP 177):** Steht `wichtigerGrund l` schon als `ja`
    oder `nein` fest, bleibt das Ergebnis bei jeder Verfeinerung der Lage gleich. -/
theorem wichtigerGrund_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l')
    (hb : wichtigerGrund l ≠ .offen) : wichtigerGrund l' = wichtigerGrund l :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (wichtigerGrund_mono h) hb).symm

/-- Wer kündigt. -/
inductive Partei
  | vermieter | mieter
  deriving DecidableEq, Repr

/-- Form der Kündigung. -/
inductive Form
  | gerichtlich | schriftlich | muendlich
  deriving DecidableEq, Repr

/-- § 33 Abs 1 Satz 1 MRG: Ist die Form wirksam? Der Mieter kündigt gerichtlich oder schriftlich, der
    Vermieter nur gerichtlich. -/
def formWirksam : Partei → Form → Bool
  | .vermieter, .gerichtlich => true
  | .vermieter, _ => false
  | .mieter, .gerichtlich => true
  | .mieter, .schriftlich => true
  | .mieter, .muendlich => false

/-- § 33 Abs 1 Satz 3 MRG: Von den in der Kündigung angeführten Gründen tragen sie diejenigen, deren
    Vorliegen feststeht (`liegtVor l g = ja`); andere Gründe kann der Vermieter in diesem Verfahren nicht
    mehr geltend machen. Offene angeführte Gründe stehen in `offeneAngefuehrteGruende`. -/
def tragendeGruende (l : Lage) (angefuehrt : List Grund) : List Grund :=
  angefuehrt.filter (fun g => liegtVor l g == .ja)

/-- § 33 Abs 1 Satz 3 MRG: Die in der Kündigung angeführten Gründe, deren Vorliegen noch offen ist
    (`liegtVor l g = offen`). -/
def offeneAngefuehrteGruende (l : Lage) (angefuehrt : List Grund) : List Grund :=
  angefuehrt.filter (fun g => liegtVor l g == .offen)

/-- Kleene-„oder“ aller angeführten Kündigungsgründe außer Z 1 (`§ 30 Abs 2 Z 2 bis 16`). -/
def andererAngefuehrterGrund (l : Lage) (angefuehrt : List Grund) : Grundlagen.Wertung.Wertung :=
  (angefuehrt.filter (· ≠ Grund.z1)).foldl
    (fun acc g => Grundlagen.Wertung.Wertung.oder acc (liegtVor l g)) .nein

/-- **Satz (Monotonie von `andererAngefuehrterGrund`, AP 177).** -/
theorem andererAngefuehrterGrund_mono {l l' : Lage} (h : l.Verfeinert l') (angefuehrt : List Grund) :
    Grundlagen.Wertung.Wertung.Verfeinert
      (andererAngefuehrterGrund l angefuehrt) (andererAngefuehrterGrund l' angefuehrt) :=
  foldl_oder_mono (liegtVor l) (liegtVor l') (liegtVor_mono h)
    (angefuehrt.filter (· ≠ Grund.z1)) .nein .nein (Grundlagen.Wertung.Wertung.verfeinert_refl _)

/-- Ausgang des Kündigungsverfahrens im Modell. -/
inductive Ausgang
  /-- Die Kündigung ist begründet und wirksam. Die richtungsrelevanten Tatsachen-Voreinstellungen wirken mit:
      zugunsten des Vermieters bzw. gegen den Mieter `mindestensHaelfteEigentum := true`,
      `abwesendKurUnterrichtBeruf := false`, `person := .vermieterSelbst` und
      `jahreSeitErwerbUnterLebenden := none`; in der Gegenrichtung `eigentumswohnungNachBegruendung := false`,
      `ersatzWirdBeschafft := false`, `mahnungNachFaelligkeit := false`, `ganzWeitergegeben := false`,
      `mieterVerstorben := false` und `weitere := []`. -/
  | kuendigungWirksam
  /-- § 33 Abs 2: Die Kündigung ist aufzuheben, weil der Mieter den Zinsrückstand rechtzeitig
      bezahlt hat (der Mieter ersetzt die Kosten, soweit ihn ohne Zahlung eine Kostenersatzpflicht
      getroffen hätte; die Kosten selbst sind nicht modelliert). -/
  | aufgehobenWegenZahlung
  /-- Kein angeführter Grund liegt vor: Die Kündigung ist aufzuheben. Die richtungsrelevanten
      Tatsachen-Voreinstellungen wirken mit: streng gegen den Vermieter `eigentumswohnungNachBegruendung := false`,
      `ersatzWirdBeschafft := false`, `mahnungNachFaelligkeit := false`, `ganzWeitergegeben := false`,
      `mieterVerstorben := false` und `weitere := []`; in der Gegenrichtung `mindestensHaelfteEigentum := true`,
      `abwesendKurUnterrichtBeruf := false`, `person := .vermieterSelbst` und
      `jahreSeitErwerbUnterLebenden := none`. -/
  | nichtBegruendet
  /-- Mindestens ein angeführter Kündigungsgrund (außer Z 1) hängt an einer offenen Wertung, und der
      Ausgang des Verfahrens hängt davon ab (AP 177). -/
  | kuendigungsgrundOffen
  /-- § 33 Abs 2: Nur Z 1 trägt, der Mieter hat rechtzeitig gezahlt, aber ob ihn am Rückstand grobes
      Verschulden trifft (RS0042773), ist offen (AP 177). Auslegung/Rechtsprechung (nicht modelliert): Nach
      OGH RS0069316 trifft den beklagten Mieter die Beweislast dafür, dass ein grobes Verschulden an der
      Nichtzahlung des Zinses nicht vorliege. -/
  | grobesVerschuldenOffen
  /-- Sowohl mindestens ein angeführter Kündigungsgrund (außer Z 1) als auch das grobe Verschulden nach
      § 33 Abs 2 sind offen, und der Ausgang hängt daran (AP 177). -/
  | kuendigungsgrundUndVerschuldenOffen
  deriving DecidableEq, Repr

/-- Ist das Ergebnis von `ausgang` offen? -/
def Ausgang.istOffen : Ausgang → Prop
  | .kuendigungsgrundOffen | .grobesVerschuldenOffen | .kuendigungsgrundUndVerschuldenOffen => True
  | _ => False

instance (a : Ausgang) : Decidable a.istOffen := by
  cases a <;> unfold Ausgang.istOffen <;> infer_instance

/-- §§ 30, 33 MRG: Ausgang einer gerichtlichen Vermieterkündigung. `grobesVerschulden` ist das grobe
    Verschulden am Zahlungsrückstand (`Grundlagen.Wertung.Wertung`, RS0042773), `zahltVorSchluss` die
    Zahlung des geschuldeten Betrags vor Schluss der der Entscheidung erster Instanz unmittelbar
    vorangehenden Verhandlung. Ein offener Kündigungsgrund oder offenes grobes Verschulden führt nie still
    zu `kuendigungWirksam`, `aufgehobenWegenZahlung` oder `nichtBegruendet`, solange der Ausgang daran
    hängt; die Tatsachen-Voreinstellungen entscheiden jedoch mit (zugunsten des Vermieters bzw. gegen den
    Mieter: `mindestensHaelfteEigentum := true`, `abwesendKurUnterrichtBeruf := false`,
    `person := .vermieterSelbst`, `jahreSeitErwerbUnterLebenden := none`; streng gegen den Vermieter:
    `eigentumswohnungNachBegruendung := false`, `ersatzWirdBeschafft := false`,
    `mahnungNachFaelligkeit := false`, `ganzWeitergegeben := false`, `mieterVerstorben := false`,
    `weitere := []`). -/
def ausgang (l : Lage) (angefuehrt : List Grund) (grobesVerschulden : Grundlagen.Wertung.Wertung)
    (zahltVorSchluss : Bool) : Ausgang :=
  let z1Traegt := decide (Grund.z1 ∈ angefuehrt) && (liegtVor l .z1 == .ja)
  match andererAngefuehrterGrund l angefuehrt with
  | .ja => .kuendigungWirksam
  | .nein =>
      if !z1Traegt then .nichtBegruendet
      else if !zahltVorSchluss then .kuendigungWirksam
      else match grobesVerschulden with
        | .ja => .kuendigungWirksam
        | .nein => .aufgehobenWegenZahlung
        | .offen => .grobesVerschuldenOffen
  | .offen =>
      if !z1Traegt then .kuendigungsgrundOffen
      else if !zahltVorSchluss then .kuendigungWirksam
      else match grobesVerschulden with
        | .ja => .kuendigungWirksam
        | .nein => .kuendigungsgrundOffen
        | .offen => .kuendigungsgrundUndVerschuldenOffen

/-- **Satz (bestimmt bleibt bestimmt, `ausgang`, AP 177):** Steht der Ausgang des Kündigungsverfahrens schon
    fest (kein Offen-Ausgang), bleibt er bei jeder Verfeinerung der Lage und von `grobesVerschulden`
    gleich. -/
theorem ausgang_bestimmt_bleibt {l l' : Lage} (hl : l.Verfeinert l') (angefuehrt : List Grund)
    {g g' : Grundlagen.Wertung.Wertung} (hg : Grundlagen.Wertung.Wertung.Verfeinert g g')
    (zahltVorSchluss : Bool) (hb : ¬ (ausgang l angefuehrt g zahltVorSchluss).istOffen) :
    ausgang l' angefuehrt g' zahltVorSchluss = ausgang l angefuehrt g zahltVorSchluss := by
  have ha := andererAngefuehrterGrund_mono hl angefuehrt
  have hz1 : liegtVor l' .z1 = liegtVor l .z1 := by
    obtain ⟨hm, hr, hu, _⟩ := hl
    simp [liegtVor, hm, hr, hu]
  unfold ausgang at hb ⊢
  rw [hz1]
  generalize (decide (Grund.z1 ∈ angefuehrt) && (liegtVor l .z1 == .ja)) = z1 at hb ⊢
  generalize h1 : andererAngefuehrterGrund l angefuehrt = a1 at ha hb ⊢
  generalize h2 : andererAngefuehrterGrund l' angefuehrt = a2 at ha ⊢
  cases a1 <;> cases a2 <;> cases z1 <;> cases zahltVorSchluss <;> cases g <;> cases g' <;>
    simp_all [Grundlagen.Wertung.Wertung.Verfeinert, Ausgang.istOffen]

/-! ## Nachzahlen beim Mietrückstand (§ 33 Abs 2 und 3 MRG) -/

/-- In welchem Verfahren die Zahlung des Rückstands die Kündigung oder Auflösung aufheben kann. -/
inductive Rueckstandsverfahren
  /-- Gerichtliche Kündigung wegen Mietrückstands (§ 30 Abs 2 Z 1). -/
  | kuendigungZ1
  /-- Rechtsstreit wegen Aufhebung und Räumung, weil der Zins nach Einmahnung nicht vollständig entrichtet war (§ 1118 ABGB). -/
  | raeumung1118
  /-- Jedes andere Verfahren, auch eine Kündigung aus anderen Gründen: § 33 Abs 2 und 3 sagen dazu nichts. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 33 Abs 2 Satz 1 MRG: Ist der „geschuldete Betrag“ (alle bis zur Beschlussfassung fällig gewordenen Beträge,
    OGH RS0070380) vollständig und „vor Schluß der“ letzten Verhandlung erster Instanz entrichtet? Beträge in Cent, Tage
    als fortlaufende Tagesnummern. Am Tag des Schlusses selbst hängt es an der Uhrzeit: `offen`. -/
def rechtzeitigEntrichtet (geschuldetCent gezahltCent zahlungstag schlusstag : Nat) : Grundlagen.Wertung.Wertung :=
  if gezahltCent < geschuldetCent then .nein
  else if schlusstag < zahlungstag then .nein
  else if zahlungstag = schlusstag then .offen
  else .ja

/-- § 33 Abs 2 Satz 1 und Abs 3 MRG: Hebt die Zahlung die Kündigung oder Auflösung auf? Verlangt: rechtzeitig und
    vollständig entrichtet, kein grobes Verschulden am Rückstand (Wertung, Beweislast beim Mieter, RS0069316), bei der
    Kündigung außerdem rechtzeitig erhobene Einwendungen (sonst gibt es kein Verfahren mehr, in dem aufgehoben wird,
    §§ 562, 571 ZPO; die Wiedereinsetzung bleibt außer Betracht). -/
def nachzahlungRettet (v : Rueckstandsverfahren) (einwendungenRechtzeitig : Bool)
    (entrichtet grobesVerschulden : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  match v with
  | .kuendigungZ1 =>
      if einwendungenRechtzeitig then Grundlagen.Wertung.Wertung.und entrichtet (Grundlagen.Wertung.Wertung.nicht grobesVerschulden)
      else .nein
  | .raeumung1118 => Grundlagen.Wertung.Wertung.und entrichtet (Grundlagen.Wertung.Wertung.nicht grobesVerschulden)
  | .anderes => .offen

/-- § 33 Abs 2: Ein Cent zu wenig, ein Tag zu spät oder grobes Verschulden genügen, damit die Zahlung nicht hilft;
    bei genauer und früherer Zahlung ohne grobes Verschulden hilft sie. -/
theorem nachzahlung_grenzen :
    rechtzeitigEntrichtet 100000 100000 9 10 = .ja ∧ rechtzeitigEntrichtet 100000 99999 9 10 = .nein ∧
    rechtzeitigEntrichtet 100000 100000 11 10 = .nein ∧ rechtzeitigEntrichtet 100000 100000 10 10 = .offen ∧
    rechtzeitigEntrichtet 0 0 1 2 = .ja ∧
    nachzahlungRettet .kuendigungZ1 true .ja .nein = .ja ∧ nachzahlungRettet .kuendigungZ1 true .ja .ja = .nein ∧
    nachzahlungRettet .kuendigungZ1 true .ja .offen = .offen ∧ nachzahlungRettet .kuendigungZ1 false .ja .nein = .nein ∧
    nachzahlungRettet .kuendigungZ1 true .nein .nein = .nein ∧ nachzahlungRettet .raeumung1118 false .ja .nein = .ja ∧
    nachzahlungRettet .raeumung1118 false .ja .ja = .nein ∧ nachzahlungRettet .anderes true .ja .nein = .offen := by
  decide

/-- § 33 Abs 2 Satz 1: Bei reiner Kündigung wegen Rückstands sagen `ausgang` und `nachzahlungRettet` dasselbe: Steht
    fest, ob rechtzeitig entrichtet wurde, wird genau dann aufgehoben, wenn `nachzahlungRettet` das bejaht. -/
theorem nachzahlung_wie_ausgang (l : Lage) (h : liegtVor l .z1 = .ja) (g : Grundlagen.Wertung.Wertung) (z : Bool) :
    ausgang l [.z1] g z = .aufgehobenWegenZahlung ↔
      nachzahlungRettet .kuendigungZ1 true (Grundlagen.Wertung.Wertung.ofBool z) g = .ja := by
  cases z <;> cases g <;> simp [ausgang, andererAngefuehrterGrund, h, nachzahlungRettet, Grundlagen.Wertung.Wertung.ofBool,
    Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.nicht]

/-! ## Sätze -/

/-- § 33 Abs 1 Satz 1 MRG: Der Vermieter kündigt nur gerichtlich. -/
theorem vermieter_nur_gerichtlich (f : Form) :
    formWirksam .vermieter f = true ↔ f = .gerichtlich := by
  cases f <;> simp [formWirksam]

/-- § 33 Abs 1 Satz 3 MRG: Ein Grund, der nicht in der Kündigung angeführt ist, trägt sie nie. -/
theorem nur_angefuehrte_gruende_tragen (l : Lage) (angefuehrt : List Grund) (g : Grund)
    (h : g ∈ tragendeGruende l angefuehrt) : g ∈ angefuehrt := by
  unfold tragendeGruende at h
  exact (List.mem_filter.mp h).1

/-- § 30 Abs 2 Z 1 MRG: Unter acht Tagen Rückstand ist die Mietzinsrückstandskündigung nie begründet. -/
theorem rueckstand_unter_acht_tage_kein_grund (l : Lage) (h : l.rueckstandTage < 8) :
    liegtVor l .z1 = .nein := by
  have hle : ¬ (8 ≤ l.rueckstandTage) := by omega
  simp [liegtVor, hle, Grundlagen.Wertung.Wertung.ofBool]

private theorem und_nein (a : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung.und a .nein = .nein := by
  cases a <;> rfl

private theorem oder_ja (a : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung.oder a .ja = .ja := by
  cases a <;> rfl

/-- § 30 Abs 3 Satz 2 MRG: Wer das Miethaus durch Rechtsgeschäft unter Lebenden erworben hat, kann
    Z 8 erst nach zehn Jahren geltend machen (auch bei offenen Eigenbedarfswertungen). -/
theorem eigenbedarf_z8_erst_nach_zehn_jahren (l : Lage) (n : Nat)
    (hn : l.eigenbedarf.jahreSeitErwerbUnterLebenden = some n) (h : n < 10) :
    liegtVor l .z8 = .nein := by
  have hle : ¬ (10 ≤ n) := by omega
  simp [liegtVor, zehnJahreErfuellt, hn, hle, Grundlagen.Wertung.Wertung.ofBool, und_nein]

/-- § 30 Abs 2 Z 9 MRG: Ohne Ersatz für den Mieter liegt Z 9 nie vor (auch bei offener Dringlichkeit). -/
theorem z9_ohne_ersatz_kein_grund (l : Lage) (h : l.eigenbedarf.ersatzWirdBeschafft = false) :
    liegtVor l .z9 = .nein := by
  simp [liegtVor, h, Grundlagen.Wertung.Wertung.ofBool, und_nein]

/-- § 30 Abs 3 Satz 3 MRG: Ein Miteigentümer unter der Hälfte kann weder Z 8 noch Z 9 geltend machen (auch
    bei offenen Eigenbedarfswertungen). -/
theorem miteigentuemer_unter_haelfte_kein_eigenbedarf (l : Lage)
    (h : l.eigenbedarf.mindestensHaelfteEigentum = false) :
    liegtVor l .z8 = .nein ∧ liegtVor l .z9 = .nein := by
  simp [liegtVor, h, Grundlagen.Wertung.Wertung.ofBool, und_nein]

/-- § 30 Abs 2 Z 8 MRG: Bei der vom Wohnungseigentümer nach Begründung vermieteten Eigentumswohnung
    genügt dringender Eigenbedarf (`dringend = ja`, für den Vermieter oder Nachkommen) ohne den größeren
    Nachteil (selbst wenn `unverhaeltnismaessigGroessererNachteil` offen ist), sofern die Zehnjahressperre
    erfüllt ist und der Vermieter wenigstens zur Hälfte Eigentümer ist. -/
theorem eigentumswohnung_ohne_interessenabwaegung (l : Lage)
    (hd : l.eigenbedarf.dringend = .ja) (hw : l.eigenbedarf.eigentumswohnungNachBegruendung = true)
    (hp : l.eigenbedarf.person = .vermieterSelbst ∨ l.eigenbedarf.person = .verwandteAbsteigend)
    (hz : zehnJahreErfuellt l.eigenbedarf = true) (hm : l.eigenbedarf.mindestensHaelfteEigentum = true) :
    liegtVor l .z8 = .ja := by
  rcases hp with hp | hp <;>
    simp [liegtVor, hd, hw, hp, hz, hm, Grundlagen.Wertung.Wertung.ofBool,
      Grundlagen.Wertung.Wertung.und, oder_ja]

/-- § 33 Abs 2 MRG: Wer nur wegen Z 1 gekündigt wird, ohne grobes Verschulden (`nein`) vor Schluss der
    Verhandlung zahlt, dem gegenüber wird die Kündigung aufgehoben. -/
theorem zahlung_hebt_zinsrueckstandskuendigung_auf (l : Lage) (h : liegtVor l .z1 = .ja) :
    ausgang l [.z1] .nein true = .aufgehobenWegenZahlung := by
  simp [ausgang, andererAngefuehrterGrund, h]

/-- § 33 Abs 2 MRG: Bei grobem Verschulden (`ja`) hilft die Zahlung nicht, die Kündigung bleibt wirksam. -/
theorem grobes_verschulden_zahlung_hilft_nicht (l : Lage) (h : liegtVor l .z1 = .ja) :
    ausgang l [.z1] .ja true = .kuendigungWirksam := by
  simp [ausgang, andererAngefuehrterGrund, h]

/-- § 33 Abs 2 MRG (AP 177): Ist das grobe Verschulden offen, führt rechtzeitige Zahlung bei reiner
    Z-1-Kündigung zu `grobesVerschuldenOffen`, nie still zu `kuendigungWirksam` oder
    `aufgehobenWegenZahlung`. -/
theorem grobes_verschulden_offen_bei_zahlung (l : Lage) (h : liegtVor l .z1 = .ja) :
    ausgang l [.z1] .offen true = .grobesVerschuldenOffen := by
  simp [ausgang, andererAngefuehrterGrund, h]

/-! ## Beispiele (Nicht-Leerheit, jeder Ausgang) -/

/-- Rückstand: Mahnung, 10 Tage Rückstand bei üblicher Frist von 5 Tagen: Grund (`ja`, damit auch
    `wichtigerGrund = ja` trotz offener übriger Wertungen). Mit 7 Tagen, ohne Mahnung oder innerhalb der
    üblichen Frist: kein Grund (`nein`). Bei Standard-`Lage` `{}` bleiben die offenen Wertungen offen
    (`wichtigerGrund {} = offen`); erst wenn alle Wertungsgründe verneint sind, gilt `wichtigerGrund = nein`. -/
theorem beispiel_zinsrueckstand :
    let l : Lage := { mahnungNachFaelligkeit := true, rueckstandTage := 10, ueblicheFristTage := 5 }
    let keinGrund : Lage :=
      { erheblichNachteiligerGebrauch := .nein, unverhaeltnismaessigHoheGegenleistung := .nein,
        regelmaessigVerwendet := .ja, eigenbedarf := { dringend := .nein } }
    liegtVor l .z1 = .ja ∧ liegtVor { l with rueckstandTage := 7 } .z1 = .nein ∧
    liegtVor { l with mahnungNachFaelligkeit := false } .z1 = .nein ∧
    liegtVor { l with ueblicheFristTage := 14 } .z1 = .nein ∧
    wichtigerGrund l = .ja ∧ wichtigerGrund {} = .offen ∧ wichtigerGrund keinGrund = .nein := by
  decide

/-- Eigenbedarf für die Tochter bei dringendem Bedarf (`ja`) und größerem Nachteil (`ja`): Grund Z 8;
    das Haus wurde vor sechs Jahren gekauft: gesperrt (`nein`, auch bei offenen Wertungen); vor zehn
    Jahren: wieder möglich (`ja`); ohne größeren Nachteil (`nein`): kein Grund; Bedarf für die Mutter nur
    nach Z 9 und nur mit Ersatz. -/
theorem beispiel_eigenbedarf :
    let e : Eigenbedarf :=
      { person := .verwandteAbsteigend, dringend := .ja
        unverhaeltnismaessigGroessererNachteil := .ja }
    liegtVor { eigenbedarf := e } .z8 = .ja ∧
    liegtVor { eigenbedarf := { e with jahreSeitErwerbUnterLebenden := some 6 } } .z8 = .nein ∧
    liegtVor { eigenbedarf := { jahreSeitErwerbUnterLebenden := some 6 } } .z8 = .nein ∧
    liegtVor { eigenbedarf := { e with jahreSeitErwerbUnterLebenden := some 10 } } .z8 = .ja ∧
    liegtVor { eigenbedarf := { e with unverhaeltnismaessigGroessererNachteil := .nein } } .z8 = .nein ∧
    liegtVor { eigenbedarf := { e with unverhaeltnismaessigGroessererNachteil := .offen } } .z8 = .offen ∧
    liegtVor { eigenbedarf := { e with person := .verwandteAufsteigend } } .z8 = .nein ∧
    liegtVor { eigenbedarf := { e with person := .verwandteAufsteigend, ersatzWirdBeschafft := true } }
      .z9 = .ja ∧
    liegtVor { eigenbedarf := { e with person := .andere, ersatzWirdBeschafft := true } } .z9 = .nein := by
  decide

/-- Z 9 trifft die Zehnjahressperre nicht: Erwerb vor sechs Jahren, aber Ersatz wird beschafft
    (`dringend := .ja`). -/
theorem beispiel_z9_nicht_gesperrt :
    liegtVor { eigenbedarf :=
      { dringend := .ja, ersatzWirdBeschafft := true
        jahreSeitErwerbUnterLebenden := some 6 } } .z9 = .ja := by
  decide

/-- Eigentumswohnung nach Wohnungseigentumsbegründung: kein größerer Nachteil nötig (`unverhaeltnismaessigGroessererNachteil`
    kann offen bleiben); ohne Eigentumswohnung bleibt Z 8 bei offenem Nachteil offen und ist bei `nein`
    verneint. -/
theorem beispiel_eigentumswohnung :
    liegtVor { eigenbedarf := { dringend := .ja, eigentumswohnungNachBegruendung := true } } .z8 = .ja ∧
    liegtVor { eigenbedarf := { dringend := .ja } } .z8 = .offen ∧
    liegtVor { eigenbedarf := { dringend := .ja, unverhaeltnismaessigGroessererNachteil := .nein } }
      .z8 = .nein := by
  decide

/-- Die weiteren Z 3 bis 6: Weitergabe, Tod des Mieters, nicht regelmäßige Verwendung, mit den
    Ausnahmen (benötigt in naher Zeit; Kur oder Beruf) samt Offen-Ausgängen. -/
theorem beispiel_weitere_gruende :
    liegtVor { ganzWeitergegeben := true, benoetigtInNaherZeit := .nein } .z4 = .ja ∧
    liegtVor { ganzWeitergegeben := true, benoetigtInNaherZeit := .ja,
               unverhaeltnismaessigHoheGegenleistung := .nein } .z4 = .nein ∧
    liegtVor { ganzWeitergegeben := true } .z4 = .offen ∧
    liegtVor { mieterVerstorben := true, dientEintrittsberechtigten := .nein } .z5 = .ja ∧
    liegtVor { mieterVerstorben := true, dientEintrittsberechtigten := .ja } .z5 = .nein ∧
    liegtVor { mieterVerstorben := true } .z5 = .offen ∧
    liegtVor { regelmaessigVerwendet := .nein } .z6 = .ja ∧
    liegtVor { regelmaessigVerwendet := .nein, abwesendKurUnterrichtBeruf := true } .z6 = .nein ∧
    liegtVor { abwesendKurUnterrichtBeruf := true } .z6 = .nein ∧
    liegtVor {} .z6 = .offen ∧
    liegtVor { erheblichNachteiligerGebrauch := .ja } .z3 = .ja ∧
    liegtVor {} .z3 = .offen ∧
    liegtVor { weitere := [.z13] } .z13 = .ja ∧ liegtVor { weitere := [.z13] } .z12 = .nein ∧
    liegtVor { weitere := [.z10] } .z10 = .ja ∧
    liegtVor { weitere := [.z10], eigenbedarf := { mindestensHaelfteEigentum := false } } .z10 = .nein := by
  decide

/-- Form: Der Vermieter nur gerichtlich, der Mieter auch schriftlich, mündlich nie. -/
theorem beispiel_form :
    formWirksam .vermieter .gerichtlich = true ∧ formWirksam .vermieter .schriftlich = false ∧
    formWirksam .mieter .schriftlich = true ∧ formWirksam .mieter .muendlich = false := by
  decide

/-- Verfahren: alle sechs Ausgänge von `Ausgang` — Rückstand rechtzeitig bezahlt (`aufgehobenWegenZahlung`),
    nicht bezahlt oder grobes Verschulden (`kuendigungWirksam`), keine Mahnung (`nichtBegruendet`),
    Eigenbedarf liegt vor, ist aber nicht angeführt (`nichtBegruendet`), Z 1 neben Z 3 bleibt wirksam;
    sowie die drei Offen-Ausgänge (`kuendigungsgrundOffen`, `grobesVerschuldenOffen`,
    `kuendigungsgrundUndVerschuldenOffen`). -/
theorem beispiel_verfahren :
    let l : Lage := { mahnungNachFaelligkeit := true, rueckstandTage := 10, ueblicheFristTage := 5 }
    ausgang l [.z1] .nein true = .aufgehobenWegenZahlung ∧
    ausgang l [.z1] .ja true = .kuendigungWirksam ∧
    ausgang l [.z1] .offen true = .grobesVerschuldenOffen ∧
    ausgang l [.z1] .nein false = .kuendigungWirksam ∧
    ausgang l [.z1] .offen false = .kuendigungWirksam ∧
    ausgang { l with mahnungNachFaelligkeit := false } [.z1] .nein true = .nichtBegruendet ∧
    ausgang { l with eigenbedarf := { dringend := .ja, eigentumswohnungNachBegruendung := true } }
      [.z1] .ja true = .kuendigungWirksam ∧
    ausgang { eigenbedarf := { dringend := .ja, eigentumswohnungNachBegruendung := true } }
      [.z1] .nein true = .nichtBegruendet ∧
    ausgang { l with erheblichNachteiligerGebrauch := .ja } [.z1, .z3] .nein true = .kuendigungWirksam ∧
    ausgang {} [.z3] .nein false = .kuendigungsgrundOffen ∧
    ausgang l [.z1, .z3] .nein true = .kuendigungsgrundOffen ∧
    ausgang l [.z1, .z3] .offen true = .kuendigungsgrundUndVerschuldenOffen ∧
    ausgang l [.z1, .z3] .offen false = .kuendigungWirksam := by
  decide

/-- `liegtVor_bestimmt_bleibt` und `wichtigerGrund_bestimmt_bleibt` angewendet (Nicht-Leerheit:
    Zehnjahressperre entscheidet Z 8 trotz offener Wertungen; Z 1 = `ja` entscheidet `wichtigerGrund = ja`
    trotz offener übriger Wertungen). -/
example :
    let lSperre : Lage := { eigenbedarf := { jahreSeitErwerbUnterLebenden := some 6 } }
    let lZ1 : Lage := { mahnungNachFaelligkeit := true, rueckstandTage := 10, ueblicheFristTage := 5 }
    liegtVor { lSperre with eigenbedarf := { lSperre.eigenbedarf with dringend := .ja } } .z8 =
      liegtVor lSperre .z8 ∧
    wichtigerGrund { lZ1 with erheblichNachteiligerGebrauch := .nein } = wichtigerGrund lZ1 := by
  constructor
  · apply liegtVor_bestimmt_bleibt _ .z8 (by decide)
    simp [Lage.Verfeinert, Eigenbedarf.Verfeinert, Grundlagen.Wertung.Wertung.Verfeinert]
  · apply wichtigerGrund_bestimmt_bleibt _ (by decide)
    simp [Lage.Verfeinert, Eigenbedarf.Verfeinert, Grundlagen.Wertung.Wertung.Verfeinert]

/-- `ausgang_bestimmt_bleibt` angewendet — alle drei bestimmten Zweige (`kuendigungWirksam`,
    `aufgehobenWegenZahlung`, `nichtBegruendet`) mit echter Verfeinerung offener Wertungen. -/
example :
    let l : Lage := { mahnungNachFaelligkeit := true, rueckstandTage := 10, ueblicheFristTage := 5 }
    ausgang { l with erheblichNachteiligerGebrauch := .nein } [.z1, .z3] .nein false =
      ausgang l [.z1, .z3] .offen false ∧
    ausgang { l with erheblichNachteiligerGebrauch := .ja } [.z1] .nein true =
      ausgang l [.z1] .nein true ∧
    ausgang { erheblichNachteiligerGebrauch := .ja } [.z1] .ja false =
      ausgang {} [.z1] .offen false := by
  refine ⟨?_, ?_, ?_⟩
  · apply ausgang_bestimmt_bleibt _ [.z1, .z3] (Grundlagen.Wertung.Wertung.offen_verfeinert _) false (by decide)
    simp [Lage.Verfeinert, Eigenbedarf.Verfeinert, Grundlagen.Wertung.Wertung.Verfeinert]
  · apply ausgang_bestimmt_bleibt _ [.z1] (Grundlagen.Wertung.Wertung.verfeinert_refl _) true (by decide)
    simp [Lage.Verfeinert, Eigenbedarf.Verfeinert, Grundlagen.Wertung.Wertung.Verfeinert]
  · apply ausgang_bestimmt_bleibt _ [.z1] (Grundlagen.Wertung.Wertung.offen_verfeinert _) false (by decide)
    simp [Lage.Verfeinert, Eigenbedarf.Verfeinert, Grundlagen.Wertung.Wertung.Verfeinert]

end AustrianLawLean.MRG.Kuendigung
