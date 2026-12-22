import AustrianLawLean.MRG.Mietzins
import AustrianLawLean.MRG.Wertsicherung
import AustrianLawLean.MRG.Anwendungsbereich

/-!
# Prüfung 9: Hauptmietzins im Mietvertrag (§ 16 MRG, Befristungsabschlag, Wertsicherung)

Ergänzung zu Prüfung 2 (`Pruefungen.Mietvertrag`, Vollständigkeit, Befristung, Kaution, Klauselkontrolle),
die die Höhe des Mietzinses ausdrücklich nicht prüft. Prüfung 9 prüft nur die Mietzinsklausel eines
Mietvertrags über eine Wohnung gegen § 16 MRG (Richtwert, Kategorie, Zu- und Abschläge, Befristungsabschlag)
und gegen die Wertsicherung (Mieten-Wertsicherungsgesetz, KSchG).

## Dokument (erfundenes Beispiel)

Altbauwohnung in Wien (Gründerzeithaus, Baubewilligung 1890, zwölf Wohnungen, Vollanwendungsbereich des
MRG), Top 12, 60 m² Nutzfläche, Ausstattungskategorie A. Mietzinsklausel des Vertragsformblatts:

* **Berechnung (Parameter; Vertrag vor dem 1. April 2026 geschlossen):** Richtwert Wien 6,67 Euro je m² und Monat (Kundmachung BGBl. II Nr. 81/2023),
  Zuschläge 1,50 Euro, Abschläge 0,60 Euro, Lagezuschlag 3,00 Euro (Lage besser als durchschnittlich,
  Umstände dem Mieter schriftlich bis zum Vertragsabschluss mitgeteilt; Grundkostendifferenz 1000 Euro je
  m², Grenze 3,30 Euro). Das ergibt 10,57 Euro je m², 634,20 Euro im Monat; der Vertrag ist auf fünf Jahre
  befristet, daher höchstens 475,65 Euro.
* **Hauptmietzins:** 475,00 Euro monatlich (47 500 Cent), befristet. Der Vertrag weist ziffernmäßig den
  Zins für ein unbefristetes Mietverhältnis (634,20 Euro) aus (§ 16 Abs 7 Satz 2 MRG).
* **Wertsicherung:** „wertgesichert gemäß § 1 Abs. 2 und 3 des Mieten-Wertsicherungsgesetzes“ (§ 2
  MieWeG: Verweisklausel, bei Verträgen vor dem 1. Dezember 2026).

Derselbe Prüfer wird anschließend auf acht Gegenbeispiele (A bis H) losgelassen: zu hoher Zins, vergessener
Befristungsabschlag, Lagezuschlag ohne Schriftform, einseitige Wertsicherung, abweichende vertragliche
Wertsicherung, Kategorie D, Neubau (freie Vereinbarung), Teilanwendungsbereich und fehlender Zins.

## Was die Prüfung zeigt

* **Der vergessene Befristungsabschlag ist ein eigener, häufiger Fehler:** Ein Zins zwischen 475,65 Euro
  und 634,20 Euro ist beim unbefristeten Vertrag in Ordnung, beim befristeten um das Viertel zu hoch
  (`abschlag_mangel_nur_zwischen_den_grenzen`, `gegenbeispiel_abschlag_vergessen`).
* **Ein Mangel ist hier teilweise Unwirksamkeit, nicht Nichtigkeit:** Nach § 16 Abs 8 Satz 1 MRG ist die
  Vereinbarung nur insoweit unwirksam, als sie den Höchstbetrag überschreitet; der Vertrag und der
  zulässige Teil des Zinses bleiben (`MRG.Mietzins.mehrzahlungMonat`). Eine Wertsicherung, die vom Modell
  des Mieten-Wertsicherungsgesetzes abweicht, wird auf dessen Modell begrenzt (§ 1 Abs 4 MieWeG).
* **Die Prüfung sagt nicht „zulässig“, wo sie es nicht weiß:** Bei freier Vereinbarung (§ 16 Abs 1,
  „angemessen“) und außerhalb des Vollanwendungsbereichs rechnet sie nichts nach und weist einen Hinweis
  aus (`gegenbeispiel_neubau_frei`, `gegenbeispiel_teilanwendung`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen.
MRG § 1 (`NOR40105099`), § 15a (`NOR40268862`), § 16 (`NOR40273694`); Richtwertgesetz §§ 1, 2, 5
(`NOR40022132`, `NOR12037194`, `NOR40273703`); Kundmachung BGBl. II Nr. 81/2023 (`NOR40251861`);
Mieten-Wertsicherungsgesetz §§ 1, 2, 4 (`NOR40274266`, `NOR40274267`, `NOR40274269`); KSchG § 6 Abs 1 Z 5
(`NOR40274264`, zur einseitigen Wertsicherung OGH RS0115215, siehe `MRG.Mietvertrag`).

## Nicht modelliert

* Die Höhe der Zu- und Abschläge und der Grundkostendifferenz im Einzelfall (Parameter, siehe
  `MRG.Mietzins`), der „angemessene Betrag“ nach § 16 Abs 1, Mietverträge außerhalb des Vollanwendungs-
  bereichs (nur Hinweis) und die Wahl des Richtwerts nach dem Abschlusstag (Parameter; ab 1. April 2026 siehe `RichtWG.Richtwert.richtwertAb2026`).
* Betriebskosten, Umsatzsteuer, Heizkosten und Entgelt für Einrichtung (§ 25 MRG): die Prüfung betrifft
  den Hauptmietzins netto.
* Zahlenmäßig nicht nachgerechnet: die Indexierung im Einzelnen (siehe `MRG.Wertsicherung`), die
  Verjährung und Rückforderung (siehe `Faelle.Altbauwohnung`) und die weiteren Mängel des Vertrags
  (Prüfung 2).

## Zusammenhang mit Prüfung 10

`Pruefungen.Mietvertragscheck` (Prüfung 10) nimmt den Vertrag, wie er vorliegt (Tatsachen, Abschlusstag,
Klauseln mit Zahlen), leitet die Eingaben dieser Prüfung daraus ab und beweist, dass jeder Mangel dieser
Prüfung auch dort vorkommt (`abwaerts_p9`). Unterschied bei der Mindestdauer der Befristung: Diese Prüfung kennt den
Abschlusstag nicht und rechnet immer nach § 29 MRG in der Fassung ab 1. Jänner 2026 (§ 49k Abs 4 MRG); die
Prüfung 10 wählt die Fassung nach dem Abschlusstag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Prüfung 9: Hauptmietzins im Mietvertrag (§ 16 MRG, Befristungsabschlag, Wertsicherung) | `muster_mietzins_zulaessig`, `gegenbeispiel_abschlag_vergessen`, `gegenbeispiel_wertsicherung`, `gegenbeispiel_neubau_frei`, `abschlag_mangel_nur_zwischen_den_grenzen`

namespace AustrianLawLean.Pruefungen.Mietzins

open MRG.Mietzins MRG.Anwendungsbereich

/-- Die Wertsicherungsregelung der Mietzinsklausel. -/
inductive Wertsicherungsklausel
  /-- Keine Wertsicherung. -/
  | keine
  /-- Verweis auf das Berechnungsmodell des § 1 Abs 2 (und 3) MieWeG (§ 2 MieWeG). -/
  | gesetzlichesModell
  /-- Eigener Index oder eigene Termine (etwa vierteljährlich, Schwellenwert), die vom Modell abweichen. -/
  | vertraglichAbweichend
  /-- Nur Erhöhung, keine Senkung bei fallendem Index. -/
  | nurNachOben
  deriving DecidableEq, Repr

/-- Die Mietzinsklausel eines Wohnungsmietvertrags und die Tatsachen, die für die Prüfung nötig sind. -/
structure Klausel where
  /-- Anwendungsbereich nach § 1 MRG (siehe `MRG.Anwendungsbereich.bereich`). -/
  bereich : Bereich := .voll
  /-- Ausstattung der Wohnung zum Zeitpunkt des Vertragsabschlusses (§ 15a). -/
  ausstattung : Ausstattung
  /-- Die Fälle des § 16 Abs 1 (freie Vereinbarung bis zum angemessenen Betrag). -/
  abs1 : Abs1Lage := {}
  /-- Richtwert des Bundeslands in Cent je m² und Monat zum Abschluss (Kundmachung). -/
  richtwertCent : Option Nat := none
  /-- Zu- und Abschläge und Lage. -/
  zuschlaege : Zuschlaege := {}
  /-- Höchstbeträge der Kategorie D. -/
  katD : KategorieD := {}
  /-- Befristeter Hauptmietvertrag nach § 29 Abs 1 Z 3 MRG (Abschlag nach § 16 Abs 7). -/
  befristet : Bool := false
  /-- Vereinbarter monatlicher Hauptmietzins in Cent. -/
  mietzinsCent : Option Nat := none
  /-- Der Vertrag weist den Zins für ein unbefristetes Mietverhältnis ziffernmäßig aus (§ 16 Abs 7
      Satz 2). -/
  unbefristeterZinsAusgewiesenCent : Option Nat := none
  /-- Wertsicherung. -/
  wertsicherung : Wertsicherungsklausel := .keine
  /-- Verbrauchergeschäft im Sinn des KSchG (Vermieter Unternehmer, Mieter Verbraucher). -/
  verbrauchergeschaeft : Bool := true

/-- Ein Mangel der Mietzinsklausel. -/
inductive Mangel
  /-- Der Mietzins fehlt. -/
  | fehltMietzins
  /-- Der Richtwert fehlt (Ausstattungskategorien A bis C im Vollanwendungsbereich). -/
  | fehltRichtwert
  /-- Die Kategorie lässt sich nach § 15a Abs 1 nicht bestimmen: Die Höhe ist nicht prüfbar. -/
  | pruefungNichtMoeglich
  /-- § 16 Abs 4 MRG: Lagezuschlag ohne bessere Lage oder ohne rechtzeitige Schriftform. -/
  | lagezuschlagUnzulaessig
  /-- § 16 Abs 3 MRG: Lagezuschlag über 0,33 vH der Grundkostendifferenz. -/
  | lagezuschlagUeberGrenze
  /-- § 16 Abs 2, 5, 8 MRG: Hauptmietzins über dem Höchstbetrag, im Überschuss unwirksam. -/
  | hauptmietzinsUeberHoechstzins
  /-- § 16 Abs 7 MRG: Der Zins liegt über dem Höchstbetrag des befristeten, aber nicht über dem des
      unbefristeten Vertrags: Der Abschlag von 25 vH wurde nicht beachtet. -/
  | befristungsabschlagNichtBeachtet
  /-- § 6 Abs 1 Z 5 KSchG, OGH RS0115215: Wertsicherung nur nach oben im Verbrauchergeschäft
      unwirksam. -/
  | einseitigeWertsicherungUnwirksam
  /-- § 1 Abs 4 MieWeG: Die Klausel weicht zum Nachteil der Mieterin oder des Mieters vom Modell des
      Abs 2 und 3 ab; die Erhöhung wird auf das Modell begrenzt. -/
  | wertsicherungWeichtAb
  deriving DecidableEq, Repr

/-- Ein Hinweis, der keinen Mangel darstellt, aber zeigt, was die Prüfung nicht prüft. -/
inductive Hinweis
  /-- § 16 Abs 1: bis zum angemessenen Betrag, der nicht berechnet wird. -/
  | angemessenerBetragNichtGeprueft
  /-- § 16 gilt im Bereich der Klausel nicht (Teilanwendung, Vollausnahme, außerhalb des MRG). -/
  | mietzinsgrenzeGiltNicht
  /-- Der Bereich ist nicht modelliert (Abs 3: WGG). -/
  | mietzinsgrenzeUnbekannt
  /-- § 16 Abs 7 Satz 2: Der Abschlag fällt bei Umwandlung in einen unbefristeten Vertrag nur weg, wenn
      der unbefristete Zins ziffernmäßig ausgewiesen ist; hier fehlt die Ausweisung. -/
  | abschlagWegfallNichtAusgewiesen
  deriving DecidableEq, Repr

/-- Wird die Mietzinshöhe nach § 16 MRG geprüft (Vollanwendungsbereich, nicht frei vereinbart)? -/
def hoeheWirdGeprueft (k : Klausel) : Bool :=
  k.bereich == .voll && !freiVereinbart k.ausstattung k.abs1

/-- Höchstzins in Cent je Monat nach § 16 Abs 2, 5 und 7 MRG; `none`, wenn Kategorie oder Richtwert
    fehlen. -/
def hoechst (k : Klausel) (befristetMitAbschlag : Bool) : Option Nat :=
  match kategorie k.ausstattung with
  | none => none
  | some .d =>
      some (hoechstzins .d k.ausstattung.brauchbar (k.ausstattung.nutzflaecheM2 * 100) 0
        k.zuschlaege k.katD befristetMitAbschlag)
  | some kat =>
      match k.richtwertCent with
      | none => none
      | some rw =>
          some (hoechstzins kat k.ausstattung.brauchbar (k.ausstattung.nutzflaecheM2 * 100) rw
            k.zuschlaege k.katD befristetMitAbschlag)

/-- Der Mangel an der Zinshöhe, wenn der Zins `m` den Höchstzins `hb` (mit Abschlag, falls befristet)
    übersteigt, `hu` ist der Höchstzins ohne Abschlag. -/
def zinsMangel (m hb hu : Nat) (befristet : Bool) : List Mangel :=
  if m ≤ hb then []
  else if befristet && m ≤ hu then [.befristungsabschlagNichtBeachtet]
  else [.hauptmietzinsUeberHoechstzins]

/-- Stufe 1: Vollständigkeit (Zins und Berechnungsgrundlage). -/
def vollstaendigkeitsMaengel (k : Klausel) : List Mangel :=
  (if k.mietzinsCent.isNone then [.fehltMietzins] else []) ++
  (if hoeheWirdGeprueft k then
     (match kategorie k.ausstattung with
      | none => [.pruefungNichtMoeglich]
      | some .d => []
      | some _ => if k.richtwertCent.isNone then [.fehltRichtwert] else [])
   else [])

/-- Mängel am Lagezuschlag (§ 16 Abs 3 und 4 MRG); nur für Kategorien A bis C. -/
def lagezuschlagMaengel (k : Klausel) : List Mangel :=
  let z := k.zuschlaege
  (if 0 < z.lagezuschlagBegehrt && !(z.lageBesserAlsDurchschnitt && z.lageSchriftlichBekanntgegeben)
   then [.lagezuschlagUnzulaessig] else []) ++
  (if z.lageBesserAlsDurchschnitt && z.lageSchriftlichBekanntgegeben &&
      lageGrenze z.grundkostenDifferenz < z.lagezuschlagBegehrt
   then [.lagezuschlagUeberGrenze] else [])

/-- Mängel an der Zinshöhe (§ 16 Abs 2, 5, 7 MRG), nur wenn geprüft wird und alle Angaben da sind. -/
def hoehenMaengel (k : Klausel) : List Mangel :=
  match hoeheWirdGeprueft k, k.mietzinsCent, hoechst k k.befristet, hoechst k false with
  | true, some m, some hb, some hu =>
      (if kategorie k.ausstattung == some .d then [] else lagezuschlagMaengel k) ++
        zinsMangel m hb hu k.befristet
  | _, _, _, _ => []

/-- Gilt das Berechnungsmodell des § 1 MieWeG für die Klausel? Es gilt für Wohnungsmietverträge im
    Anwendungsbereich des MRG einschließlich der Mietgegenstände des § 1 Abs 4 MRG (§ 1 Abs 1 Satz 2
    MieWeG), nicht für Geschäftsräumlichkeiten (`abs1.nichtWohnzweck`). -/
def gesetzlichesModellGilt (k : Klausel) : Bool :=
  (k.bereich == .voll || k.bereich == .teil) && !k.abs1.nichtWohnzweck

/-- Mängel der Wertsicherung. Eine Klausel, die nur Erhöhungen vorsieht, sieht keine Verminderung bei
    fallendem Index vor, wie § 1 Abs 2 Z 1 MieWeG sie vorsieht („erhöht oder vermindert“): Sie weicht
    zum Nachteil der Mieterin oder des Mieters ab (§ 1 Abs 4 MieWeG), auch beim privaten Vermieter. Beim
    Verbrauchergeschäft kommt die Unwirksamkeit nach § 6 Abs 1 Z 5 KSchG dazu. -/
def wertsicherungsMaengel (k : Klausel) : List Mangel :=
  (if k.wertsicherung == .nurNachOben && k.verbrauchergeschaeft then [.einseitigeWertsicherungUnwirksam] else []) ++
  (if gesetzlichesModellGilt k && (k.wertsicherung == .vertraglichAbweichend || k.wertsicherung == .nurNachOben)
   then [.wertsicherungWeichtAb] else [])

/-- Stufe 2: Rechtskonformität. -/
def klauselMaengel (k : Klausel) : List Mangel :=
  hoehenMaengel k ++ wertsicherungsMaengel k

/-- Gesamtprüfung. -/
def pruefe (k : Klausel) : List Mangel :=
  vollstaendigkeitsMaengel k ++ klauselMaengel k

/-- Die Hinweise zur Prüfung. -/
def hinweise (k : Klausel) : List Hinweis :=
  (match gilt k.bereich .mietzins16 with
   | some false => [.mietzinsgrenzeGiltNicht]
   | none => [.mietzinsgrenzeUnbekannt]
   | some true => if freiVereinbart k.ausstattung k.abs1 then [.angemessenerBetragNichtGeprueft] else []) ++
  (if k.befristet && k.unbefristeterZinsAusgewiesenCent.isNone && hoeheWirdGeprueft k
   then [.abschlagWegfallNichtAusgewiesen] else [])

/-- Ist die Klausel vollständig und frei von Mängeln? -/
def zulaessig (k : Klausel) : Bool :=
  (pruefe k).isEmpty

/-! ## Sätze -/

/-- § 16 Abs 8 Satz 1 MRG: Ein Zins ist genau dann ohne Mangel, wenn er den Höchstbetrag nicht
    übersteigt (bei Befristung den Höchstbetrag nach Abschlag). -/
theorem zins_ohne_mangel_gdw (m hb hu : Nat) (b : Bool) :
    zinsMangel m hb hu b = [] ↔ m ≤ hb := by
  unfold zinsMangel
  split
  · simp_all
  · split <;> simp_all

/-- § 16 Abs 7 MRG: Der Mangel „Befristungsabschlag nicht beachtet“ tritt nur bei befristeten Verträgen
    und nur zwischen den beiden Höchstbeträgen auf. -/
theorem abschlag_mangel_nur_zwischen_den_grenzen (m hb hu : Nat) (b : Bool)
    (h : Mangel.befristungsabschlagNichtBeachtet ∈ zinsMangel m hb hu b) :
    b = true ∧ hb < m ∧ m ≤ hu := by
  unfold zinsMangel at h
  split at h
  · simp at h
  · split at h
    · simp_all
    · simp at h

/-- Bei unbefristetem Vertrag gibt es den Mangel „Abschlag vergessen“ nicht. -/
theorem unbefristet_kein_abschlagsmangel (m hb hu : Nat) :
    Mangel.befristungsabschlagNichtBeachtet ∉ zinsMangel m hb hu false := by
  unfold zinsMangel
  split
  · simp
  · simp

/-- Ist der Zins überhaupt zu hoch (über `hb`), meldet der Prüfer genau einen Mangel an der Höhe. -/
theorem zu_hoher_zins_genau_ein_mangel (m hb hu : Nat) (b : Bool) (h : hb < m) :
    (zinsMangel m hb hu b).length = 1 := by
  unfold zinsMangel
  have : ¬ m ≤ hb := by omega
  simp [this]; split <;> simp

/-- § 6 Abs 1 Z 5 KSchG: Eine Wertsicherung nur nach oben im Verbrauchergeschäft ist immer ein Mangel,
    gleich wie die Klausel sonst lautet. -/
theorem einseitige_wertsicherung_immer_mangel (k : Klausel) (h : k.wertsicherung = .nurNachOben)
    (hv : k.verbrauchergeschaeft = true) :
    Mangel.einseitigeWertsicherungUnwirksam ∈ pruefe k ∧ zulaessig k = false := by
  have hm : Mangel.einseitigeWertsicherungUnwirksam ∈ pruefe k := by
    simp [pruefe, klauselMaengel, wertsicherungsMaengel, h, hv]
  refine ⟨hm, ?_⟩
  unfold zulaessig
  cases hp : pruefe k with
  | nil => rw [hp] at hm; contradiction
  | cons _ _ => rfl

/-! ## Das Musterdokument -/

/-- Altbau Wien, Top 12: 60 m², Kategorie A, 5 Jahre befristet, Richtwert 6,67 Euro, Zuschläge,
    Lagezuschlag; 475,00 Euro Hauptmietzins, unbefristeter Zins ausgewiesen, Verweisklausel zur
    Wertsicherung. -/
def musterKlausel : Klausel :=
  { ausstattung := { nutzflaecheM2 := 60 }
    richtwertCent := some 667
    zuschlaege :=
      { sonstigeZuschlaege := 150, sonstigeAbschlaege := 60, lagezuschlagBegehrt := 300
        lageBesserAlsDurchschnitt := true, lageSchriftlichBekanntgegeben := true
        grundkostenDifferenz := 100000 }
    befristet := true
    mietzinsCent := some 47500
    unbefristeterZinsAusgewiesenCent := some 63420
    wertsicherung := .gesetzlichesModell }

/-- **Frage:** Besteht der Muster-Mietzins (475 Euro für 60 m² Altbau in Wien, Kategorie A, fünf Jahre
    befristet, Wertsicherung nach dem Gesetzesmodell) die Prüfung?
    **Antwort:** Ja. Höchstzins 475,65 Euro (634,20 Euro minus 25 vH), vereinbart 475,00 Euro; der Zins
    liegt darunter, und es gibt keinen Hinweis. -/
theorem muster_mietzins_zulaessig :
    kategorie musterKlausel.ausstattung = some .a ∧
    hoechst musterKlausel true = some 47565 ∧ hoechst musterKlausel false = some 63420 ∧
    vollstaendigkeitsMaengel musterKlausel = [] ∧ klauselMaengel musterKlausel = [] ∧
    zulaessig musterKlausel = true ∧ hinweise musterKlausel = [] := by
  decide

/-- **Frage:** Gegenbeispiel A: Derselbe Vertrag mit 650 Euro Hauptmietzins. Was meldet der Prüfer?
    **Antwort:** Der Zins liegt über beiden Höchstbeträgen (475,65 Euro befristet, 634,20 Euro
    unbefristet) und ist insoweit unwirksam (§ 16 Abs 8 MRG): `hauptmietzinsUeberHoechstzins`. -/
theorem gegenbeispiel_zu_hoch :
    pruefe { musterKlausel with mietzinsCent := some 65000 } = [.hauptmietzinsUeberHoechstzins] := by
  decide

/-- **Frage:** Gegenbeispiel B: 600 Euro bei Befristung auf fünf Jahre. Was meldet der Prüfer?
    **Antwort:** Der Zins läge beim unbefristeten Vertrag unter 634,20 Euro, das genügt bei Befristung
    nicht: Der Abschlag von 25 vH wurde vergessen (§ 16 Abs 7 MRG). Beim unbefristeten Vertrag wäre
    derselbe Zins in Ordnung. -/
theorem gegenbeispiel_abschlag_vergessen :
    pruefe { musterKlausel with mietzinsCent := some 60000 } = [.befristungsabschlagNichtBeachtet] ∧
    pruefe { musterKlausel with mietzinsCent := some 60000, befristet := false } = [] := by
  decide

/-- **Frage:** Gegenbeispiel C: Der Lagezuschlag von 3,00 Euro wurde dem Mieter erst nach Vertragsabschluss
    mitgeteilt. Was meldet der Prüfer?
    **Antwort:** Ohne Bekanntgabe in Schriftform bis zum Vertragsabschluss ist der Lagezuschlag
    unzulässig (§ 16 Abs 4 MRG). Ohne ihn liegt der Höchstzins nur bei 340,65 Euro; 475 Euro sind zu
    hoch. Der Prüfer meldet beides. -/
theorem gegenbeispiel_lagezuschlag_formfehler :
    let k := { musterKlausel with
      zuschlaege := { musterKlausel.zuschlaege with lageSchriftlichBekanntgegeben := false } }
    hoechst k true = some 34065 ∧
    pruefe k = [.lagezuschlagUnzulaessig, .hauptmietzinsUeberHoechstzins] := by
  decide

/-- **Frage:** Gegenbeispiel D: Die Wertsicherung soll nur bei steigendem Index gelten (Verbrauchergeschäft),
    oder sie soll vierteljährlich und nach einem eigenen Schwellenwert erhöhen. Was meldet der Prüfer?
    **Antwort:** Nein, so geht es nicht: Die einseitige Klausel ist im Verbrauchergeschäft unwirksam
    (§ 6 Abs 1 Z 5 KSchG) und weicht außerdem vom Modell des Mieten-Wertsicherungsgesetzes ab, das
    Erhöhung und Verminderung vorsieht; die abweichende Klausel bleibt, wird aber auf dieses Modell
    begrenzt (§ 1 Abs 4): Erhöhung nur am 1. April und nur im dortigen Umfang. Bei einem privaten
    Vermieter entfällt nur der KSchG-Mangel; der Mangel nach § 1 Abs 4 MieWeG bleibt. Für
    Geschäftsräumlichkeiten gilt das Mieten-Wertsicherungsgesetz nicht. -/
theorem gegenbeispiel_wertsicherung :
    pruefe { musterKlausel with wertsicherung := .nurNachOben } =
      [.einseitigeWertsicherungUnwirksam, .wertsicherungWeichtAb] ∧
    pruefe { musterKlausel with wertsicherung := .nurNachOben, verbrauchergeschaeft := false } =
      [.wertsicherungWeichtAb] ∧
    pruefe { musterKlausel with wertsicherung := .vertraglichAbweichend } = [.wertsicherungWeichtAb] ∧
    pruefe { musterKlausel with wertsicherung := .nurNachOben, verbrauchergeschaeft := false,
                                abs1 := { nichtWohnzweck := true } } = [] ∧
    pruefe { musterKlausel with wertsicherung := .keine } = [] := by
  decide

/-- **Frage:** Gegenbeispiel E: Eine Substandardwohnung (Kategorie D: Klosett am Gang, 40 m², nicht
    brauchbarer Zustand) wird um 200 Euro vermietet. Zulässig?
    **Antwort:** Nein. Für Kategorie D gilt der Höchstbetrag des § 16 Abs 5 MRG von 1,13 Euro je m² (seit
    1. April 2026, Verlautbarung der Statistik Austria), also 45,20 Euro; 200 Euro sind zu hoch. -/
theorem gegenbeispiel_kategorie_d :
    let k : Klausel := { ausstattung := { nutzflaecheM2 := 40, wcImInneren := false, brauchbar := false }
                         mietzinsCent := some 20000 }
    kategorie k.ausstattung = some .d ∧ hoechst k false = some 4520 ∧
    pruefe k = [.hauptmietzinsUeberHoechstzins] := by
  decide

/-- **Frage:** Gegenbeispiel F: Neubau nach 1945 (§ 16 Abs 1 Z 2 MRG), 1200 Euro für 60 m². Meldet der
    Prüfer einen Mangel?
    **Antwort:** Nein, aber er prüft die Höhe nicht: Bei freier Vereinbarung gilt nur der „angemessene
    Betrag“, den das Modell nicht berechnet (Hinweis `angemessenerBetragNichtGeprueft`). -/
theorem gegenbeispiel_neubau_frei :
    let k : Klausel := { ausstattung := { nutzflaecheM2 := 60 }, abs1 := { neubauNach1945 := true }
                         mietzinsCent := some 120000 }
    pruefe k = [] ∧ hinweise k = [.angemessenerBetragNichtGeprueft] := by
  decide

/-- **Frage:** Gegenbeispiel G: Neubau von 2010 im Teilanwendungsbereich (§ 1 Abs 4 MRG): Gilt die
    Mietzinsobergrenze?
    **Antwort:** Nein, § 16 gilt dort nicht; die Prüfung rechnet nichts nach und weist darauf hin
    (`mietzinsgrenzeGiltNicht`). -/
theorem gegenbeispiel_teilanwendung :
    let k : Klausel := { bereich := .teil, ausstattung := { nutzflaecheM2 := 60 }, mietzinsCent := some 120000 }
    pruefe k = [] ∧ hinweise k = [.mietzinsgrenzeGiltNicht] := by
  decide

/-- **Frage:** Gegenbeispiel H: Der Vertrag nennt keinen Mietzins, oder bei Kategorie A fehlt der
    Richtwert. Was meldet der Prüfer? Und wenn die Wohnung nicht einzuordnen ist?
    **Antwort:** Der Prüfer meldet `fehltMietzins` bzw. `fehltRichtwert`; ist die Wohnung nicht
    brauchbar, hat aber Wasser und Klosett, lässt sich die Kategorie nach § 15a Abs 1 MRG nicht
    bestimmen: `pruefungNichtMoeglich`. -/
theorem gegenbeispiel_unvollstaendig :
    vollstaendigkeitsMaengel { musterKlausel with mietzinsCent := none } = [.fehltMietzins] ∧
    vollstaendigkeitsMaengel { musterKlausel with richtwertCent := none } = [.fehltRichtwert] ∧
    vollstaendigkeitsMaengel
      { ausstattung := { nutzflaecheM2 := 40, standardRaeume := false, brauchbar := false }
        mietzinsCent := some 10000 } = [.pruefungNichtMoeglich] ∧
    hinweise { musterKlausel with unbefristeterZinsAusgewiesenCent := none } = [.abschlagWegfallNichtAusgewiesen] ∧
    hinweise { musterKlausel with bereich := .teil, unbefristeterZinsAusgewiesenCent := none } =
      [.mietzinsgrenzeGiltNicht] := by
  decide

end AustrianLawLean.Pruefungen.Mietzins
