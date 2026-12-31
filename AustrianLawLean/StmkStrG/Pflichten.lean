import AustrianLawLean.StmkStrG.Anrainer
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964: weitere Anrainerpflichten, Anschlüsse, Entschädigung, Verfahren (§§ 24 bis 27, 47)

Fassung: RIS, Landesrecht Steiermark, Stichtag 25. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000068. Geltende Dokumente: § 24
`LST40000930`, § 25 `LST40000931`, § 25a `LST40000932`, § 26 `LST40000933`, § 27 `LST40000934` (gültig ab 5. 7. 2008), § 47
`LST40028095` (gültig ab 17. 7. 2021).
Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000068):
* **§ 24 Abs 1 Z 4:** „Wird die Zustimmung nicht binnen sechs Wochen nach Einlagen des Antrages erteilt, so entscheidet auf Antrag die Landesregierung bzw. die Gemeinde über die Ausnahmebewilligung.“
* **§ 25 Abs 1:** „Teiche, Sand- und Schottergruben, die an einer Straße liegen, müssen vom Grundeigentümer (Nutzungsberechtigten) auf seine Kosten entsprechend eingefriedet werden.“
* **§ 25 Abs 2:** „Verrichtungen, die die Straße zu gefährden geeignet sind, dürfen, unbeschadet der etwa nach anderen Vorschriften erforderlichen behördlichen Genehmigung, nur mit Zustimmung der Straßenverwaltung erfolgen.“
* **§ 25 Abs 3:** „sind, abgesehen von den etwa sonst notwendigen Bewilligungen, nur dann in der Nähe von Straßen zu gestatten, wenn nach den örtlichen Verhältnissen oder durch entsprechende Vorkehrungen jede Gefährdung der Straße und des Verkehrs vermieden wird.“
* **§ 25 Abs 5:** „Straßengräben dürfen nur mit Bewilligung und nach den Weisungen der Straßenverwaltung überbrückt oder muldenförmig ausgepflastert werden.“
* **§ 25a Abs 2a:** „deren Anpassung oder gänzliche Entfernung mit Bescheid auf Kosten des Anschlussberechtigten anzuordnen, wenn die seit der Gestattung erfolgte Änderung der Straßenbenutzung durch den Anschlussberechtigten dies erfordert.“
* **§ 26 Abs 1:** „Die Straßenverwaltung ist berechtigt, einen Streifen von 1 m Breite der an die Straße angrenzenden, nicht bewirtschafteten oder sonst nicht genutzten Grundstücke zeitweilig zur Ablagerung von Schotter, Straßenkot, Grabenaushub und Straßenbaumaterialien zu benützen, wenn hiefür wegen der geringen Breite des Straßengrundes kein entsprechender Platz zur Verfügung steht.“
* **§ 26 Abs 2:** „Es ist verboten, Hausabwässer, Abwässer aus Betrieben und Jauche auf die Straße oder in die Straßengräben abzuleiten. Die Ableitung der Dachwässer, Drainagewässer, Brunnenwässer und sonstiger gereinigter Flüssigkeiten bedarf der Zustimmung der Straßenverwaltung.“
* **§ 27 Abs 3:** „Der Anspruch auf Schadloshaltung setzt aber im Falle des § 26 Abs. 2 voraus, daß der Grundeigentümer (Nutzungsberechtigte) durch die Ableitung oder Ablagerung von Wasser, Schnee, Streugut etc. eine empfindliche Einbuße erlitten hat.“
* **§ 47 Abs 1:** „In diesen Verständigungen ist auch zugleich eine mündliche Verhandlung auf einen Zeitpunkt binnen zwei bis vier Wochen anzuberaumen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 25. 12. 2026 (`LStVwG Stmk 1964`): § 24 2 Treffer, § 25 1, § 25a 0, § 26 3, § 27 0, alle
gesehen. OGH, VfGH und Entscheidungstexte nicht abgefragt.

* VwGH 30. 10. 1980, 1320/78 (ECLI:AT:VWGH:1980:1978001320.X01), zum Verbot der Ableitung auf Interessentenwege ohne Zustimmung
  (heute § 26 Abs 2): es »bezieht sich auf Maßnahmen zur Veränderung der natürlichen Abflußverhältnisse, welche nach der Einrichtung des Weges und
  nach dem Inkrafttreten der Novelle LGBl. Nr. 202/63 - also ab dem 26.8.1963 - vorgenommen wurden«. Daher die Eingabe `veraenderungNach1963`
  in `ableitungZulaessig`; die Übertragung auf andere Straßen ist eine **Analogie**.
* VwGH 17. 2. 2004, 2001/06/0051 (ECLI:AT:VWGH:2004:2001060051.X01): Das Kotfängerverbot gibt keine Ermächtigung für einen Entfernungsauftrag; `ableitungZulaessig` sagt nur, ob die
  Ableitung erlaubt ist.

## Geltungsbeginn

§§ 24 bis 27: modelliert ist die Fassung seit 5. 7. 2008 (LGBl. Nr. 60/2008). Frühere Dokumente: § 25a ohne Abs 2a, § 27 mit anderer
Entschädigungsregel (kein Schnee und Streugut, kein EisbEG-Verweis in der heutigen Form), § 25 im Wesentlichen gleich. § 47: Fassung seit
17. 7. 2021 (vorher andere Straßengruppen für die Zuständigkeit). Die Funktionen mit Stichtag sagen für frühere Tage `none`.

## Befunde

* **Die Ersatzentscheidung nach sechs Wochen ist erst nach Ablauf beantragbar; fällt das rechnerische Ende auf ein Wochenende oder einen
  Feiertag, ist offen, ob der nächste Werktag noch zur Wartezeit zählt (`ersatz_nach_sechs_wochen`).**
* **Wer Hausabwässer, Betriebsabwässer oder Jauche auf die Straße leitet, braucht keine Zustimmung zu suchen: Sie sind verboten
  (`jauche_auch_mit_zustimmung_verboten`), soweit die Ableitung nach dem 25. 8. 1963 die natürlichen Verhältnisse verändert hat (in **Analogie** zu VwGH 1320/78, der die Zustimmung auf Interessentenwegen betraf).**
* **Schaden durch das Wasser oder den Schnee von der Straße wird nach § 26 Abs 2 nur bei empfindlicher Einbuße ersetzt
  (`empfindliche_einbusse_noetig`), Schaden durch die Benützung nach § 26 Abs 1 ohne diese Schwelle.**

## Nicht modelliert

* @nicht-modelliert 20000068/p26@LST40000933/abs1/satz2: Schneezäune und andere Vorkehrungen ohne Maß und Bedingung außer der Erforderlichkeit
* @nicht-modelliert 20000068/p26@LST40000933/abs2/satz1-2: Duldungspflicht und Kotfängerverbot ohne eigene Rechtsfolge (VwGH 2001/06/0051)
* @nicht-modelliert 20000068/p25@LST40000931/abs5/satz2: Kostentragung durch den Grundeigentümer, ohne Bedingung
* @nicht-modelliert 20000068/p24@LST40000930/abs1/z5: straßenpolizeiliche Vorschriften bleiben unberührt, ohne eigene Rechtsfolge zum Rechnen
* @nicht-modelliert 20000068/p47@LST40028095/abs1/satz1: Kundmachung des beabsichtigten Straßenbaus durch die Behörde, ohne Frist und ohne genannte Rechtsfolge
* @nicht-modelliert 20000068/p47@LST40028095/abs1/satz2: besondere Mitteilung an Anrainer und Beteiligte, ohne genannte Rechtsfolge
* @nicht-modelliert 20000068/p47@LST40028095/abs1/satz4: Verständigung der Militärbehörde, ohne genannte Rechtsfolge
* @nicht-modelliert 20000068/p47@LST40028095/abs1/satz5: Benachrichtigung der Eisenbahn- oder Luftfahrtbehörde, ohne genannte Rechtsfolge
* @nicht-modelliert 20000068/p47@LST40028095/abs1/satz6: Aufforderung an die Beteiligten, Vollmachten und Urkunden vorzuweisen, ohne genannte Rechtsfolge
* @nicht-modelliert 20000068/p24@LST40000930/abs2: Messpunkt der Abstände, gemessene Entfernung ist Eingabe in `AustrianLawLean.StmkStrG.Bauabstand`
* @nicht-modelliert 20000068/p27@LST40000934/abs1/satz2: Anhörung der Bezirksforstinspektion; der Verweis auf Abs 3 passt nicht zu den Fällen des § 27 Abs 3, Wortlautfrage
* @nicht-modelliert 20000068/p47@LST40028095/abs3/satz2-4: Pflichtinhalt des Bescheids zu entzogenen Straßenteilen, Vorbehalt und Frist haben
  keine Rechenregel (Satz 1 in `AustrianLawLean.StmkStrG.Enteignungsverfahren`)
* § 25 Abs 4 Abstand selbst (Wertung), § 26 Abs 5
  (Rücksichtnahme ohne Rechtsfolge).
* § 27 Abs 4 Satz 2 (sinngemäße Anwendung des EisbEG für Ermittlung und Ausmaß), Höhe jeder Entschädigung.
* § 25a Abs 2 Satz 2 (Parteistellung). § 47 Abs 3 (Behörde und Parteistellung), §§ 48 bis 51 (Enteignung, Entschädigung, Betretung) stehen in
  `AustrianLawLean.StmkStrG.Enteignungsverfahren`.
-/

-- Modultabelle: §§ 24 bis 27, 47 Stmk. LStVG 1964 (Ersatzentscheidung nach sechs Wochen, Gruben, Sprengungen, Gräben, Abwasser, Entschädigung, Verhandlungsfrist) | `ersatz_nach_sechs_wochen`, `jauche_auch_mit_zustimmung_verboten`, `empfindliche_einbusse_noetig`

namespace AustrianLawLean.StmkStrG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Geltungsbeginn der modellierten §§ 24 bis 27 (LGBl. Nr. 60/2008). -/
def giltAb : Datum := ⟨2008, 7, 5⟩

/-- Geltungsbeginn des modellierten § 47 (LGBl. Nr. 80/2021). -/
def giltAb47 : Datum := ⟨2021, 7, 17⟩

/-! ## § 24: Ersatzentscheidung und Beseitigung -/

/-- **§ 24 Abs 1 Z 4**: Kann am Tag `heute` die Ersatzentscheidung der Landesregierung bzw. Gemeinde beantragt werden? Voraussetzung ist,
    dass die Zustimmung nicht binnen sechs Wochen nach Einlangen des Antrags erteilt wurde. Die sechs Wochen sind 42 Tage; fällt das
    rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, ist offen, ob die Frist auf den nächsten Werktag rückt (Lesart, § 33 Abs 2
    AVG), der Tag ist dann `offen`. Ein ausdrückliches Nein der Straßenverwaltung vor Ablauf der Frist entscheidet der Wortlaut nicht (`abgelehnt`
    macht dann `offen`, **Lesart**). `none` für Anträge vor dem Geltungsbeginn.
    @key 20000068/p24@LST40000930/abs1/z4 -/
def ersatzAntraegbar (eingelangt heute : Datum) (erteilt abgelehnt : Bool) : Option Wertung :=
  if eingelangt.lt giltAb || heute.jahr < 2000 then none
  else some <|
    if erteilt then .nein
    else
      match rechtzeitigMitOderOhneVerschiebung (eingelangt.plusTage 42) heute with
      | .ja => if abgelehnt then .offen else .nein
      -- COVID-19-Unterbrechung 22. 3. bis 30. 4. 2020: ob sie die Wartezeit verlängert, ist nicht geprüft.
      | .nein =>
        if eingelangt.le ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (eingelangt.plusTage 42)
            && decide (heute.toTag ≤ (eingelangt.plusTage 42).toTag + 44) then .offen else .ja
      | .offen => .offen

/-- Die zuständige Behörde. -/
inductive Behoerde where
  | landesregierung | gemeinde
  deriving DecidableEq, Repr

/-- **§ 24 Abs 3**: Wer ordnet die Beseitigung eines vorschriftswidrig herbeigeführten Zustandes an? Nur bei einem durch vorschriftswidriges Verhalten herbeigeführten Zustand und auf Antrag der
    Straßenverwaltung (sonst `none`). Z 1 bis 3 schließt die Zufahrtstraßen nach Z 2 und Z 2a ein.
    @key 20000068/p24@LST40000930/abs3 -/
def beseitigungsBehoerde (vorschriftswidrigerZustand strasseNachZ1bis3 antragStrassenverwaltung : Bool) : Option Behoerde :=
  if !(vorschriftswidrigerZustand && antragStrassenverwaltung) then none
  else some (if strasseNachZ1bis3 then .landesregierung else .gemeinde)

/-! ## § 25: Sonstige Anliegerverpflichtungen -/

/-- **§ 25 Abs 1**: Teiche, Sand- und Schottergruben an der Straße muss der Grundeigentümer auf seine Kosten einfrieden.
    @key 20000068/p25@LST40000931/abs1 -/
def einfriedungspflicht (teichOderGrube anDerStrasse : Bool) : Bool := teichOderGrube && anDerStrasse

/-- **§ 25 Abs 2**: Eine Verrichtung, die die Straße gefährden kann, darf **nur** mit Zustimmung der Straßenverwaltung erfolgen. Die
    Zustimmung ist eine notwendige Bedingung: Ist die Verrichtung geeignet zu gefährden und fehlt die Zustimmung, `nein`; sonst `offen`,
    denn der Absatz sagt nicht, dass die Verrichtung damit erlaubt ist (andere Genehmigungen und § 25 Abs 7 bleiben).
    @key 20000068/p25@LST40000931/abs2 -/
def verrichtungZulaessig (geeignetZuGefaehrden : Wertung) (zustimmung : Bool) : Wertung :=
  if !zustimmung && geeignetZuGefaehrden == .ja then .nein else .offen

/-- **§ 25 Abs 3**: Steinsprengungen, Pöller und Schießstätten **in der Nähe von Straßen** sind **nur dann** zu gestatten, wenn jede
    Gefährdung vermieden wird: Wird sie nicht vermieden, `nein`; sonst bleiben andere Bewilligungen offen (`offen`). Nicht in der Nähe:
    `none` (der Satz regelt den Fall nicht).
    @key 20000068/p25@LST40000931/abs3 -/
def sprengungGestattbar (inDerNaehe : Bool) (gefaehrdungVermieden : Wertung) : Option Wertung :=
  if !inDerNaehe then none
  else some (match gefaehrdungVermieden with
    | .nein => .nein
    | _ => .offen)

/-- **§ 25 Abs 4**: Holz und anderes Material darf **nur** so gelagert werden, dass es den Verkehr nicht gefährdet und die Sicht nicht
    beeinträchtigt. Gefährdet es den Verkehr oder beeinträchtigt es die Sicht, `nein`; sonst `offen` (der Satz nennt notwendige Bedingungen).
    @key 20000068/p25@LST40000931/abs4 -/
def lagerungZulaessig (gefaehrdetVerkehr beeintraechtigtSicht : Wertung) : Wertung :=
  match gefaehrdetVerkehr.nicht.und beeintraechtigtSicht.nicht with
  | .nein => .nein
  | _ => .offen

/-- Die Arten, über den Straßengraben zu fahren (§ 25 Abs 5). -/
inductive Grabenquerung where
  | ueberbruecktOderGepflastert (bewilligt weisungenBefolgt : Bool)
  | ohne
  deriving DecidableEq, Repr

/-- **§ 25 Abs 5**: Überbrücken oder Auspflastern **nur** mit Bewilligung und nach Weisungen; Überfahren ohne beides ist verboten.
    Fehlt die Bewilligung oder werden die Weisungen nicht befolgt, `nein`; sonst `offen` (notwendige Bedingungen).
    @key 20000068/p25@LST40000931/abs5/satz1
    @key 20000068/p25@LST40000931/abs5/satz3 -/
def grabenquerungZulaessig : Grabenquerung → Wertung
  | .ueberbruecktOderGepflastert bewilligt weisungen => if bewilligt && weisungen then .offen else .nein
  | .ohne => .nein

/-- **§ 25 Abs 7**: Das Einackern der Straßengräben sowie das Abdämmen oder Verschlammen der Fahrbahn oder der Gräben ist untersagt.
    @key 20000068/p25@LST40000931/abs7 -/
def untersagt (einackernGraben abdaemmenOderVerschlammen : Bool) : Bool := einackernGraben || abdaemmenOderVerschlammen

/-! ## § 25a: Entscheidung, Anpassung, Kosten -/

/-- **§ 25a Abs 2 Satz 1**: Wird die Zustimmung zum Anschluss nicht erteilt, entscheidet die Landesregierung (Landesstraße) bzw. die Gemeinde.
    @key 20000068/p25a@LST40000932/abs2 -/
def anschlussBehoerde : Anrainer.AnStrasse → Behoerde
  | .landesstrasse => .landesregierung
  | .gemeindeflaeche => .gemeinde

/-- **§ 25a Abs 2 Satz 3**: Vorschriftswidrige Anschlüsse sind über Antrag der Straßenverwaltung zu beseitigen.
    @key 20000068/p25a@LST40000932/abs2 -/
def anschlussBeseitigung (vorschriftswidrig antrag : Bool) : Bool := vorschriftswidrig && antrag

/-- **§ 25a Abs 2a**: Anpassung oder Entfernung einer Zu- oder Abfahrt, wenn die seit der Gestattung geänderte Nutzung durch den
    Anschlussberechtigten dies erfordert, auf Antrag der Straßenverwaltung. `none` für Gestattungen vor dem 5. 7. 2008 (Abs 2a gab es
    nicht; ob er auf alte Gestattungen wirkt, ist nicht geprüft).
    @key 20000068/p25a@LST40000932/abs2a -/
def zufahrtAnpassen (gestattet : Datum) (nutzungGeaendert erforderlich antrag : Wertung) : Option Wertung :=
  if gestattet.lt giltAb then none
  else some (antrag.und (nutzungGeaendert.und erforderlich))

/-- Wer trägt die Kosten? -/
inductive Traeger where
  | gemeinde | grundeigentuemer
  deriving DecidableEq, Repr

/-- **§ 25a Abs 3**: Bau, Erhaltung und Änderungen eines Anschlusses trägt die Gemeinde, die an eine Verkehrsfläche des Landes angeschlossen
    hat, sonst der Grundeigentümer der angeschlossenen Grundstücke. Abs 1 Satz 3 nennt für dieselben Kosten den Erhalter der angeschlossenen
    Straße; wo dieser nicht einer der beiden ist, sagt das Modell nichts (Wortlautfrage).
    @key 20000068/p25a@LST40000932/abs3 -/
def anschlussKostenTraeger (gemeindeAnLandesflaeche : Bool) : Traeger :=
  if gemeindeAnLandesflaeche then .gemeinde else .grundeigentuemer

/-! ## § 26: Benützungsrecht und Duldung -/

/-- **§ 26 Abs 1 Satz 1**: Die Straßenverwaltung darf höchstens einen Meter breiten Streifen nicht bewirtschafteter oder sonst nicht
    genutzter, **an die Straße angrenzender** Grundstücke **zeitweilig** zur Ablagerung von Schotter, Straßenkot, Grabenaushub und Baumaterial
    benützen, wenn wegen der geringen Breite des Straßengrundes kein Platz da ist. `breiteCm` ist die Breite des benützten Streifens.
    @key 20000068/p26@LST40000933/abs1/satz1 -/
def streifenBenuetzen (angrenzend genutzt keinPlatzAufStrassengrund zeitweilig ablagerungStrassenmaterial : Bool) (breiteCm : Nat) : Bool :=
  angrenzend && !genutzt && keinPlatzAufStrassengrund && zeitweilig && ablagerungStrassenmaterial && decide (breiteCm ≤ 100)

/-- Die Flüssigkeiten des § 26 Abs 2. -/
inductive Fluessigkeit where
  | hausabwasser | betriebsabwasser | jauche
  | dachwasser | drainagewasser | brunnenwasser | sonstigeGereinigte
  deriving DecidableEq, Repr

/-- Verbotene Flüssigkeiten (§ 26 Abs 2 Satz 3), im Unterschied zu den zustimmungsbedürftigen (Satz 4). -/
def Fluessigkeit.verboten : Fluessigkeit → Bool
  | .hausabwasser | .betriebsabwasser | .jauche => true
  | _ => false

/-- **§ 26 Abs 2 Sätze 3 und 4**, mit der Einschränkung aus VwGH 1320/78: Das Verbot bzw. die Zustimmungspflicht gilt für Maßnahmen, die die
    natürlichen Abflussverhältnisse nach der Einrichtung der Straße und nach dem 25. 8. 1963 verändert haben (`veraenderungNach1963`; der
    Rechtssatz betrifft die Zustimmungspflicht auf Interessentenwegen, die Übertragung auf das Verbot und andere Straßen ist **Analogie**); ohne eine solche Veränderung sagt das Modell
    `offen`. Die Zustimmung ist eine notwendige Bedingung: Ohne sie `nein`, mit ihr `offen` (andere Schranken wie § 25 Abs 7 bleiben).
    @key 20000068/p26@LST40000933/abs2/satz3
    @key 20000068/p26@LST40000933/abs2/satz4 -/
def ableitungZulaessig (f : Fluessigkeit) (veraenderungNach1963 zustimmung : Bool) : Wertung :=
  if !veraenderungNach1963 then .offen
  else if f.verboten || !zustimmung then .nein
  else .offen

/-- `ableitungZulaessig` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung. -/
def ableitungZulaessigAm (tag : Datum) (f : Fluessigkeit) (veraenderungNach1963 zustimmung : Bool) : Option Wertung :=
  if tag.lt giltAb then none else some (ableitungZulaessig f veraenderungNach1963 zustimmung)

/-! ## § 27: Entscheidung, Entschädigung, Schadenersatz -/

/-- **§ 27 Abs 1 Satz 1** (`false` = Landes-, Eisenbahn-Zufahrt- und Konkurrenzstraßen): Über Notwendigkeit und Umfang der Maßnahmen nach § 26 entscheidet bei Landes-, Eisenbahnzufahrt- und
    Konkurrenzstraßen die Landesregierung, bei Gemeindestraßen und Interessentenwegen die Gemeinde.
    @key 20000068/p27@LST40000934/abs1/satz1 -/
def behoerde27 (gemeindeOderInteressentenweg : Bool) : Behoerde :=
  if gemeindeOderInteressentenweg then .gemeinde else .landesregierung

/-- **§ 27 Abs 2 Satz 1**: Angemessene Entschädigung, wenn der Eigentümer im Fall des § 25 Abs 2 in einer Benützung beschränkt wird, die ihm
    schon **vor dem Bestand der Straße** rechtmäßig zustand.
    @key 20000068/p27@LST40000934/abs2/satz1 -/
def entschaedigungNutzungsbeschraenkung (vorBestandRechtmaessig beschraenkt nachteilEntstanden : Bool) : Bool :=
  vorBestandRechtmaessig && beschraenkt && nachteilEntstanden

/-- **§ 27 Abs 2 Satz 2**: Bei einer auf Antrag der Straßenverwaltung verfügten Wirtschaftsbeschränkung (§ 26 Abs 3) nur, wenn der
    nachhaltige Ertrag eine wesentliche Minderung im Verhältnis zur bisherigen Gesamtnutzung erfährt.
    @key 20000068/p27@LST40000934/abs2/satz2 -/
def entschaedigungWald (verfuegtAufAntrag : Bool) (wesentlicheMinderung : Wertung) : Wertung :=
  if verfuegtAufAntrag then wesentlicheMinderung else .nein

/-- Wodurch der Schaden nach § 27 Abs 3 entstand. -/
inductive Schadensquelle where
  /-- Benützung nach § 26 Abs 1. -/
  | benuetzung
  /-- Ableitung oder Ablagerung von Wasser, Schnee, Streugut nach § 26 Abs 2. -/
  | ableitung
  deriving DecidableEq, Repr

/-- **§ 27 Abs 3**: Schadloshaltung; bei der Ableitung nur bei empfindlicher Einbuße. Gläubiger ist der Eigentümer bzw. der allein
    geschädigte Nutzungsberechtigte.
    @key 20000068/p27@LST40000934/abs3 -/
def schadloshaltung (q : Schadensquelle) (schaden : Bool) (empfindlicheEinbusse : Wertung) : Wertung :=
  if !schaden then .nein
  else match q with
    | .benuetzung => .ja
    | .ableitung => empfindlicheEinbusse

/-- **§ 27 Abs 4 Satz 1**: Ohne gütliche Vereinbarung entscheidet die Behörde des Abs 1.
    @key 20000068/p27@LST40000934/abs4 -/
def entscheidetBehoerde (vereinbarung gemeindeOderInteressentenweg : Bool) : Option Behoerde :=
  if vereinbarung then none else some (behoerde27 gemeindeOderInteressentenweg)

/-! ## § 47: Verfahren vor dem Straßenbau -/

/-- **§ 47 Abs 1 Satz 3**: Vor Neuanlage, Verlegung oder Umbau der Straßen nach § 7 Abs 1 Z 1 bis 4 ist die mündliche Verhandlung „binnen
    zwei bis vier Wochen“ anzuberaumen, gemessen ab der Verständigung. Vor 14 Tagen `nein`; fällt das Ende der vier Wochen auf einen freien
    Tag, ist der nächste Werktag `offen` (wie bei den anderen Fristen, Lesart). `none` vor dem Geltungsbeginn.
    @key 20000068/p47@LST40028095/abs1/satz3 -/
def verhandlungFristgerecht (verstaendigt verhandlung : Datum) : Option Wertung :=
  if verstaendigt.lt giltAb47 || verhandlung.jahr < 2000 then none
  else some (if (verstaendigt.plusTage 14).toTag ≤ verhandlung.toTag then
    rechtzeitigMitOderOhneVerschiebung (verstaendigt.plusTage 28) verhandlung else .nein)

/-- **§ 47 Abs 2**: Bei Bauvorhaben von geringfügigem Umfang **kann** von der Verhandlung abgesehen werden, wenn dies ohne Beeinträchtigung
    des öffentlichen Interesses und der Beteiligten geschehen kann; sonst muss verhandelt werden (`nein`). Ist beides erfüllt, bleibt es Ermessen
    (`offen`).
    @key 20000068/p47@LST40028095/abs2 -/
def absehenVonVerhandlung (geringfuegig ohneBeeintraechtigung : Wertung) : Wertung :=
  match geringfuegig.und ohneBeeintraechtigung with
  | .nein => .nein
  | _ => .offen

/-! ## Sätze -/

/-- **Vor Ablauf der sechs Wochen ist die Ersatzentscheidung nicht beantragbar, danach ist sie es, außer in dem Fall der COVID-19-Zeit, den die Funktion offen lässt,** (ohne Zustimmung und ohne Ablehnung);
    die Zustimmung schließt sie aus. -/
theorem ersatz_nach_sechs_wochen (e h : Datum) (hg : e.lt giltAb = false) (hh : ¬ h.jahr < 2000) :
    ersatzAntraegbar e h true false = some .nein ∧
      (rechtzeitigMitOderOhneVerschiebung (e.plusTage 42) h = .ja → ersatzAntraegbar e h false false = some .nein) ∧
      (rechtzeitigMitOderOhneVerschiebung (e.plusTage 42) h = .nein →
        (e.le ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (e.plusTage 42) && decide (h.toTag ≤ (e.plusTage 42).toTag + 44)) = false →
        ersatzAntraegbar e h false false = some .ja) := by
  refine ⟨by simp [ersatzAntraegbar, hg, hh], fun hj => ?_, fun hn => ?_⟩
  · simp [ersatzAntraegbar, hg, hh, hj]
  · intro hc
    simp only [ersatzAntraegbar, hg, hh, hn, hc]
    simp

/-- **Verbotene Flüssigkeiten werden auch mit Zustimmung nicht zulässig.** -/
theorem jauche_auch_mit_zustimmung_verboten (f : Fluessigkeit) (h : f.verboten = true) (z : Bool) :
    ableitungZulaessig f true z = .nein := by
  simp [ableitungZulaessig, h]

/-- **Die anderen Flüssigkeiten sind ohne Zustimmung unzulässig; mit ihr sagt der Satz nicht „erlaubt“.** -/
theorem gereinigte_ohne_zustimmung_nein (f : Fluessigkeit) (h : f.verboten = false) :
    ableitungZulaessig f true false = .nein ∧ ableitungZulaessig f true true = .offen := by
  simp [ableitungZulaessig, h]

/-- **Bei der Ableitung genügt der Schaden allein nicht**: Ohne empfindliche Einbuße keine Schadloshaltung, bei der Benützung dagegen schon. -/
theorem empfindliche_einbusse_noetig :
    schadloshaltung .ableitung true .nein = .nein ∧ schadloshaltung .benuetzung true .nein = .ja := by decide

/-- **Ohne Zustimmung ist eine gefährliche Verrichtung unzulässig; mit ihr sagt § 25 Abs 2 nicht „erlaubt“.** -/
theorem gefaehrlich_ohne_zustimmung_nein : verrichtungZulaessig .ja false = .nein ∧ verrichtungZulaessig .ja true = .offen := by decide

/-! ## Beispiele -/

example : ersatzAntraegbar ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ false false = some .ja ∧
    ersatzAntraegbar ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ false false = some .nein ∧
    ersatzAntraegbar ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ false true = some .offen ∧
    ersatzAntraegbar ⟨2008, 7, 4⟩ ⟨2009, 1, 1⟩ false false = none := by decide +kernel
example : ersatzAntraegbar ⟨2020, 3, 2⟩ ⟨2020, 5, 1⟩ false false = some .offen ∧
    ersatzAntraegbar ⟨2020, 3, 2⟩ ⟨2020, 6, 30⟩ false false = some .ja := by decide +kernel
example : ersatzAntraegbar ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true false = some .nein :=
  (ersatz_nach_sechs_wochen _ _ (by decide) (by decide)).1
/- Sechs Wochen ab dem 7. 3. 2026 enden rechnerisch am Samstag, 18. 4.: am Sonntag und am Montag, 20. 4., ist offen, am 21. 4. steht es fest. -/
example : ersatzAntraegbar ⟨2026, 3, 7⟩ ⟨2026, 4, 19⟩ false false = some .offen ∧
    ersatzAntraegbar ⟨2026, 3, 7⟩ ⟨2026, 4, 21⟩ false false = some .ja := by decide +kernel
example : beseitigungsBehoerde true true true = some .landesregierung ∧ beseitigungsBehoerde true false true = some .gemeinde ∧
    beseitigungsBehoerde true true false = none ∧ beseitigungsBehoerde false true true = none := by decide
example : einfriedungspflicht true true = true ∧ einfriedungspflicht true false = false ∧ einfriedungspflicht false true = false := by decide
example : verrichtungZulaessig .nein false = .offen ∧ verrichtungZulaessig .offen false = .offen ∧ verrichtungZulaessig .nein true = .offen := by decide
example : sprengungGestattbar true .nein = some .nein ∧ sprengungGestattbar true .ja = some .offen ∧ sprengungGestattbar true .offen = some .offen ∧
    sprengungGestattbar false .nein = none := by decide
example : lagerungZulaessig .nein .nein = .offen ∧ lagerungZulaessig .ja .nein = .nein ∧ lagerungZulaessig .nein .ja = .nein := by decide
example : grabenquerungZulaessig (.ueberbruecktOderGepflastert true true) = .offen ∧ grabenquerungZulaessig .ohne = .nein ∧
    grabenquerungZulaessig (.ueberbruecktOderGepflastert true false) = .nein ∧
    grabenquerungZulaessig (.ueberbruecktOderGepflastert false true) = .nein := by decide
example : untersagt true false = true ∧ untersagt false true = true ∧ untersagt false false = false := by decide
example : anschlussBehoerde .landesstrasse = .landesregierung ∧ anschlussBehoerde .gemeindeflaeche = .gemeinde := by decide
example : anschlussBeseitigung true true = true ∧ anschlussBeseitigung true false = false ∧ anschlussBeseitigung false true = false := by decide
example : zufahrtAnpassen ⟨2008, 7, 5⟩ .ja .ja .ja = some .ja ∧ zufahrtAnpassen ⟨2010, 1, 1⟩ .ja .nein .ja = some .nein ∧
    zufahrtAnpassen ⟨2008, 7, 4⟩ .ja .ja .ja = none := by decide
example : anschlussKostenTraeger true = .gemeinde ∧ anschlussKostenTraeger false = .grundeigentuemer := by decide
example : streifenBenuetzen true false true true true 100 = true ∧ streifenBenuetzen true false true true true 101 = false ∧
    streifenBenuetzen true true true true true 50 = false ∧ streifenBenuetzen true false false true true 50 = false ∧
    streifenBenuetzen true false true false true 50 = false ∧ streifenBenuetzen true false true true false 50 = false ∧
    streifenBenuetzen false false true true true 50 = false := by decide
example : ableitungZulaessig .jauche true true = .nein ∧ ableitungZulaessig .dachwasser true false = .nein ∧
    ableitungZulaessig .dachwasser true true = .offen ∧ ableitungZulaessig .jauche false false = .offen ∧
    ableitungZulaessigAm ⟨2008, 7, 4⟩ .jauche true true = none := by decide
example : ableitungZulaessig .hausabwasser true true = .nein := jauche_auch_mit_zustimmung_verboten _ rfl _
example : ableitungZulaessig .drainagewasser true true = .offen := (gereinigte_ohne_zustimmung_nein .drainagewasser rfl).2
example : behoerde27 true = .gemeinde ∧ behoerde27 false = .landesregierung ∧ entscheidetBehoerde true true = none ∧
    entscheidetBehoerde false false = some .landesregierung := by decide
example : entschaedigungNutzungsbeschraenkung true true true = true ∧ entschaedigungNutzungsbeschraenkung false true true = false := by decide
example : entschaedigungWald true .ja = .ja ∧ entschaedigungWald false .ja = .nein ∧ entschaedigungWald true .offen = .offen := by decide
example : schadloshaltung .ableitung true .ja = .ja ∧ schadloshaltung .benuetzung false .ja = .nein := by decide
example : verhandlungFristgerecht ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧ verhandlungFristgerecht ⟨2026, 3, 2⟩ ⟨2026, 3, 15⟩ = some .nein ∧
    verhandlungFristgerecht ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧ verhandlungFristgerecht ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein ∧
    verhandlungFristgerecht ⟨2026, 3, 7⟩ ⟨2026, 4, 6⟩ = some .offen ∧
    verhandlungFristgerecht ⟨2021, 7, 16⟩ ⟨2021, 8, 1⟩ = none := by decide +kernel
example : absehenVonVerhandlung .nein .ja = .nein ∧ absehenVonVerhandlung .ja .nein = .nein ∧ absehenVonVerhandlung .ja .ja = .offen := by decide

end AustrianLawLean.StmkStrG.Pflichten
