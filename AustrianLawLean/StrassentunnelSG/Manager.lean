import AustrianLawLean.StrassentunnelSG.Geltung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Straßentunnel-Sicherheitsgesetz: Meldungen, Übungen, Inspektionen, Berichte (§§ 3, 4, 6, 9)

Fassung: RIS, Straßentunnel-Sicherheitsgesetz (Gesetzesnummer 20004722), geltende Fassung am 30. Dezember 2026:
§ 3 `NOR40245713` (seit 28. Juli 2022), § 4 `NOR40125576` und § 9 `NOR40125580` (seit 31. Dezember 2010), § 6
`NOR40077257` (seit 9. Mai 2006). CC BY 4.0.

Zitate:
* **§ 3 Abs 5:** „Zwischen zwei aufeinander folgenden Inspektionen eines Tunnels dürfen nicht mehr als sechs Jahre
  liegen.“
* **§ 3 Abs 8:** „erstmalig über den Zeitraum vom In-Kraft-Treten dieses Bundesgesetzes bis zum Ablauf des darauf
  folgenden Kalenderjahres sowie wiederkehrend über den Zeitraum der zwei auf den letzten Berichtszeitraum folgenden
  Kalenderjahre“; „jeweils bis Ende September des auf den Berichtszeitraum folgenden Jahres“.
* **§ 4 Abs 7:** Meldebericht über alle erheblichen Störungen und Unfälle, „der innerhalb eines Monats nach dem
  Ereignis dem Tunnel-Sicherheitsbeauftragten, der Tunnel-Verwaltungsbehörde und den Einsatzdiensten zuzuleiten ist.“
* **§ 4 Abs 8:** „im Falle eines Brandes im Tunnel oder eines Unfalls, bei dem die Sicherheit von Straßennutzern im
  Tunnel gefährdet wurde“, „über Ersuchen der Tunnel-Verwaltungsbehörde“ oder „wenn es ihm sonst geboten erscheint“:
  Untersuchungsbericht; „spätestens einen Monat, nachdem er ihn selbst erhalten hat“ weiterzuleiten.
* **§ 4 Abs 10:** „erstmals im Jahr 2010 und danach jeweils im Abstand von höchstens fünf Jahren“.
* **§ 6 Abs 1:** „mindestens alle vier Jahre Großübungen“, „im Zeitraum dazwischen jährliche Teil- und/oder
  Simulationsübungen“; „In Gebieten, in denen mehrere in den Anlageverhältnissen vergleichbare Tunnel nahe
  beieinander liegen, hat die Großübung in mindestens einem dieser Tunnel stattzufinden.“
* **§ 9 Abs 5:** „spätestens am 30. April 2019 abgeschlossen sein“; für die übrigen Tunnel „bis spätestens 2029“.

Lesarten:
* **Monatsfrist:** Ende am Tag mit derselben Zahl im Folgemonat, sonst am Monatsletzten (§ 902 Abs 2 ABGB, Lesart).
  Ob sich das Ende an einem freien Tag verschiebt und nach welcher Regel (§ 903 ABGB, Samstagsregel, § 33 Abs 2 AVG),
  ordnet das Gesetz nicht an; das Modell rechnet das unverschobene und das nach § 33 Abs 2 AVG verschobene Ende und gibt
  dazwischen ‚offen‘.
* **Frühjahr 2020:** Ob die Unterbrechung der Fristen durch die COVID-19-Gesetze auch diese Berichtsfristen außerhalb
  eines anhängigen Verfahrens erfasst, ist offen: Berührt die Monatsfrist den Zeitraum 22. März bis 30. April 2020,
  bleibt ein sonst verspäteter Tag bis zum verlängerten Ende offen.
* **Höchstabstände** (vier, fünf, sechs Jahre): bis zum Jahrestag eingehalten. Liegt der Jahrestag auf einem freien
  Tag, ist bis zum nächsten Werktag offen. Beim Abstand von fünf Jahren nach § 4 Abs 10 ist außerdem offen, ob der
  Abstand in Kalenderjahren zählt.
* **Widersprüchliche Angaben:** Liegt die Zuleitung vor dem Ereignis, die Weiterleitung vor dem Erhalt oder der nächste Termin vor
  dem letzten, gibt das Modell `none` aus.
* **Jährlich** (§ 6 Abs 1 Z 2): Spätestens zwölf Monate nach der letzten Übung ist sicher eingehalten; später, aber noch
  im folgenden Kalenderjahr, offen (Kalenderjahr oder zwölf Monate); danach nicht.
* **Bis 2029** (§ 9 Abs 5): Bis Ende 2028 eingehalten; während 2029 offen (Jahresbeginn oder Jahresende); ab 2030
  nicht mehr.

**Annahme:** Der Tunnel fällt unter das Gesetz (§ 1, mehr als 500 m, Bundesstraße A oder S; siehe
`AustrianLawLean.StrassentunnelSG.Geltung`). Die Funktionen prüfen das nicht. `konformitaetRechtzeitig` setzt außerdem voraus,
dass der Tunnel bei Inkrafttreten schon für den Verkehr freigegeben war (§ 9 Abs 1).

## Geltungsbeginn

Die Funktionen für §§ 4 und 9 liefern für Stichtage vor dem 31. Dezember 2010 ‚nicht modelliert‘. Die früheren
Fassungen von § 4 (`NOR40077255`) und § 3 (`NOR40077254`, bis 27. Juli 2022) haben in § 4 Abs 7, 8 und 10 bzw.
§ 3 Abs 5 Satz 2 und Abs 8 denselben Wortlaut zu diesen Fristen; § 3 Abs 5 Satz 2 und § 6 rechnen deshalb ab dem
9. Mai 2006.

## Rechtsprechung

Siehe das Modul `AustrianLawLean.StrassentunnelSG.Geltung`: Die Treffer der Wortabfrage sagen nichts zu den hier
modellierten Paragraphen. Die Abfrage nach der Norm (§ 4) beim VwGH ergab keine Treffer, für §§ 7a und 10 ist sie nicht
gelungen. Dieses Modul zitiert keinen Rechtssatz.

## Befunde

* `berichtszeitraum_2009`: Die Berichtszeiträume sind 9. Mai 2006 bis Ende 2007, dann Zweijahresblöcke ab 2008.
* `inspektion_sechs_jahre`: Am sechsten Jahrestag ist der Abstand eingehalten, am Tag danach nicht.
* `meldebericht_monat`: Ein Meldebericht zum Ereignis vom 31. Jänner 2026 ist am 28. Februar 2026 noch rechtzeitig
  (Samstag: danach bis Montag offen).

## Nicht modelliert

* § 3 Abs 1 bis 4, 6, 7 und § 4 Abs 1 bis 4, 6, 9: Aufgaben und Zuständigkeit ohne Rechenwert.
* § 3 Abs 5a: nichtamtliche Sachverständige.
* § 6 Abs 2 und 3: Inhalt der Vereinbarung und Beurteilung der Übungen.
* § 9 Abs 1, 6: die Fristen 30. Oktober 2006 und 30. April 2007 (abgelaufen, einmalig).

@nicht-modelliert 20004722/p3/abs1: Anerkennung der Sicherheitsbeauftragten; die Anforderungen des § 5 Abs 2 sind Wertungen
@nicht-modelliert 20004722/p3/abs2: Zuständigkeit zum Genehmigungsverfahren nach § 7
@nicht-modelliert 20004722/p3/abs3: Zuständigkeit zum Genehmigungsverfahren nach § 8
@nicht-modelliert 20004722/p3/abs4: Zuständigkeit zur Erstbewertung nach § 9
@nicht-modelliert 20004722/p3/abs5/satz1: Auftrag zu wiederkehrenden Inspektionen; messbar ist nur der Höchstabstand in Satz 2
@nicht-modelliert 20004722/p3/abs5/satz3: Bericht über das Ergebnis, ohne Frist und Inhalt
@nicht-modelliert 20004722/p3/abs5/satz4: Mitwirkung der Behörde an Überprüfungen nach dem Bundesstraßengesetz, ohne Frist
@nicht-modelliert 20004722/p3/abs5a: nichtamtliche Sachverständige
@nicht-modelliert 20004722/p3/abs6: Mitteilung der nötigen Maßnahmen, keine Frist und kein Betrag
@nicht-modelliert 20004722/p3/abs7: Ermessen der Behörde zur Aussetzung des Betriebs
@nicht-modelliert 20004722/p4/abs1: allgemeine Verantwortlichkeit
@nicht-modelliert 20004722/p4/abs2: Ernennung des anerkannten Sicherheitsbeauftragten
@nicht-modelliert 20004722/p4/abs3: Sicherheitsdokumentation und Kopien, keine Frist
@nicht-modelliert 20004722/p4/abs4: Vorlage der Unterlagen
@nicht-modelliert 20004722/p4/abs6: Festlegung der Vorgangsweise bei Sperren
@nicht-modelliert 20004722/p4/abs10/satz1: Information an „geeigneten Stellen“ und im Internet, ohne Frist und Maßstab
@nicht-modelliert 20004722/p4/abs10/satz3: Grundlage und Beteiligte der Kampagnen, ohne messbaren Inhalt
@nicht-modelliert 20004722/p4/abs9: Ermöglichung der Übungen; die Abstände stehen bei § 6
@nicht-modelliert 20004722/p6/abs2: Inhalt der schriftlichen Vereinbarung über die Übungen
@nicht-modelliert 20004722/p6/abs3: Beurteilung der Übungen, keine Frist
@nicht-modelliert 20004722/p9/abs1: einmalige, abgelaufene Bewertungsfrist 30. Oktober 2006
@nicht-modelliert 20004722/p9/abs2: Vorschlag und Alternativmaßnahmen (Wertungen)
@nicht-modelliert 20004722/p9/abs3: Genehmigung der Mängelbeseitigung (Ermessen) und Befassung der Kommission
@nicht-modelliert 20004722/p9/abs4: Verweis auf § 10, siehe AustrianLawLean.StrassentunnelSG.Aenderungen
@nicht-modelliert 20004722/p9/abs6: einmalige und wiederkehrende Berichte über den Anpassungsplan, abgelaufen mit der Anpassung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 5 und 8, 4 Abs 7, 8 und 10, 6 Abs 1, 9 Abs 5 StSG: Meldebericht, Übungen, Inspektionen, Berichtszeiträume | `meldebericht_monat`, `inspektion_sechs_jahre`, `berichtszeitraum_2009`

namespace AustrianLawLean.StrassentunnelSG.Manager

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender Ende)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (beruehrt2020 verlaengertEntscheidung offenBis)
open AustrianLawLean.StrassentunnelSG.Geltung (fassungModelliert)

/-- Ende ohne Verschiebung und mit der großzügigsten Verschiebung (`Regel.avg33`: Samstag, Sonntag, Feiertag,
Karfreitag, 24. Dezember). Ob und nach welcher Regel verschoben wird, ist offen. -/
def beideEnden (rechnerisch : Datum) : Ende :=
  let b := Regel.avg33.ende (argKalender .offen) rechnerisch.toTag
  Ende.aus (min rechnerisch.toTag b.frueh) (max rechnerisch.toTag b.spaet)

/-- Ist eine Handlung am Tag `tag` innerhalb eines Monats nach `ab` (§ 902 Abs 2 ABGB, Verschiebung offen)? -/
def binnenEinemMonat (ab tag : Datum) : Wertung :=
  offenBis ((beideEnden (ab.plusMonate 1)).rechtzeitig tag.toTag) (beruehrt2020 ab (ab.plusMonate 1))
    (beideEnden (verlaengertEntscheidung ab (ab.plusMonate 1))) tag

/-- § 4 Abs 7: Meldebericht über erhebliche Störungen und Unfälle innerhalb eines Monats nach dem Ereignis. `ereignis`
ist die Wertung, ob es eine erhebliche Störung oder ein Unfall ist; das Ergebnis sagt, ob die Zuleitung am Tag `tag`
rechtzeitig ist. `none` bei einem anderen Ereignis (keine Pflicht) oder vor der Fassung.
@key 20004722/p4/abs7 -/
def meldeberichtRechtzeitig (ereignis : Wertung) (tagEreignis tag : Datum) : Option Wertung :=
  if Datum.lt tag tagEreignis then none
  else if fassungModelliert tagEreignis && ereignis != .nein then
    some (match ereignis with
      | .ja => binnenEinemMonat tagEreignis tag
      | _ => if binnenEinemMonat tagEreignis tag == .ja then .ja else .offen)
  else
    none

/-- § 4 Abs 8: Ist ein Untersuchungsbericht anzufertigen? Brand oder gefährdender Unfall (Z 1), Ersuchen der Behörde
(Z 2) oder Gebotenheit nach dem Ermessen des Tunnel-Managers (Z 3).
@key 20004722/p4/abs8 -/
def untersuchungsberichtNoetig (stichtag : Datum) (brandOderGefaehrdenderUnfall : Wertung) (ersuchen : Bool)
    (gebotenErscheint : Wertung) : Option Wertung :=
  if fassungModelliert stichtag then
    some (brandOderGefaehrdenderUnfall.oder ((Wertung.ofBool ersuchen).oder gebotenErscheint))
  else
    none

/-- § 4 Abs 8 letzter Satz: Weiterleitung spätestens einen Monat nach Erhalt durch den Tunnel-Manager.
@key 20004722/p4/abs8 -/
def weiterleitungRechtzeitig (erhalten tag : Datum) : Option Wertung :=
  if Datum.lt tag erhalten then none
  else if fassungModelliert erhalten then some (binnenEinemMonat erhalten tag) else none

/-- Höchstabstand in Jahren zwischen zwei Terminen: bis zum Jahrestag `ja`, danach `nein`; liegt der Jahrestag auf einem
freien Tag, ist bis zum nächsten Werktag `offen`. -/
def hoechstabstand (jahre : Nat) (letzter tag : Datum) : Wertung :=
  if (letzter.plusJahre jahre).jahr < 2000 then .nein
  else (beideEnden (letzter.plusJahre jahre)).rechtzeitig tag.toTag

/-- § 3 Abs 5 Satz 2: höchstens sechs Jahre zwischen zwei Inspektionen (seit 9. Mai 2006 gleich lautend).
@key 20004722/p3/abs5/satz2 -/
def inspektionsabstand (letzte naechste : Datum) : Option Wertung :=
  if Datum.le ⟨2006, 5, 9⟩ naechste && Datum.le letzte naechste then some (hoechstabstand 6 letzte naechste) else none

/-- § 6 Abs 1 Z 1: Großübungen mindestens alle vier Jahre.
@key 20004722/p6/abs1/z1 -/
def grossuebungsabstand (letzte naechste : Datum) : Option Wertung :=
  if Datum.le ⟨2006, 5, 9⟩ naechste && Datum.le letzte naechste then some (hoechstabstand 4 letzte naechste) else none

/-- § 6 Abs 1 Z 2: jährliche Teil- oder Simulationsübungen im Zeitraum dazwischen. Bis zwölf Monate nach der letzten
Übung `ja`; später, noch im folgenden Kalenderjahr, `offen`; danach `nein`.
@key 20004722/p6/abs1/z2 -/
def jaehrlicheUebung (letzte tag : Datum) : Option Wertung :=
  if Datum.le ⟨2006, 5, 9⟩ tag && Datum.le letzte tag then
    some (if Datum.le tag (letzte.plusJahre 1) then .ja
      else if tag.jahr ≤ letzte.jahr + 1 then .offen
      else .nein)
  else
    none

/-- § 6 Abs 1 Schlussteil: Liegen vergleichbare Tunnel nahe beieinander, genügt eine Großübung in einem davon.
`hatUebung` sagt je Tunnel des Gebiets, ob eine Großübung in ihm stattfand. `none`, wenn kein Tunnel angegeben ist.
@key 20004722/p6/abs1 -/
def grossuebungImGebiet (vergleichbarUndNahe : Wertung) (hatUebung : List Bool) : Option Wertung :=
  if hatUebung.isEmpty then none
  else some (
    if hatUebung.all id then .ja
    else if hatUebung.any id then vergleichbarUndNahe
    else .nein)

/-- § 4 Abs 10: Informationskampagnen erstmals 2010, dann im Abstand von höchstens fünf Jahren. Liegt die nächste
Kampagne nach dem fünften Jahrestag, aber noch im fünften Kalenderjahr, ist es offen.
@key 20004722/p4/abs10/satz2 -/
def kampagnenabstand (letzte naechste : Datum) : Option Wertung :=
  if fassungModelliert naechste && Datum.le letzte naechste then
    some (match hoechstabstand 5 letzte naechste with
      | .nein => if naechste.jahr ≤ letzte.jahr + 5 then .offen else .nein
      | w => w)
  else
    none

/-- § 3 Abs 8: Berichtszeitraum, in den ein Jahr fällt, als (erstes Jahr, letztes Jahr). 2006 und 2007 bilden den
ersten Zeitraum (ab 9. Mai 2006), danach Zweijahresblöcke. `none` vor 2006.
@key 20004722/p3/abs8 -/
def berichtszeitraum (jahr : Nat) : Option (Nat × Nat) :=
  if jahr < 2006 then none
  else if jahr ≤ 2007 then some (2006, 2007)
  else some (jahr - (jahr - 2008) % 2, jahr - (jahr - 2008) % 2 + 1)

/-- § 3 Abs 8 Satz 2: Übermittlung an die Europäische Kommission bis Ende September des Folgejahres, nur für Tunnel des
transeuropäischen Straßennetzes. Ergibt den rechnerischen letzten Tag.
@key 20004722/p3/abs8/satz2 -/
def berichtsabgabe (transeuropaeisch : Bool) (jahr : Nat) : Option Datum :=
  if transeuropaeisch then (berichtszeitraum jahr).map fun z => ⟨z.2 + 1, 9, 30⟩ else none

/-- § 9 Abs 5: Ist die Konformität eines Tunnels, dessen Maßnahmen am Tag `tag` abgeschlossen werden, fristgerecht?
@key 20004722/p9/abs5 -/
def konformitaetRechtzeitig (transeuropaeisch : Bool) (tag : Datum) : Option Wertung :=
  if fassungModelliert tag then
    some (if transeuropaeisch then Wertung.ofBool (Datum.le tag ⟨2019, 4, 30⟩)
      else if tag.jahr ≤ 2028 then .ja
      else if tag.jahr == 2029 then .offen
      else .nein)
  else
    none

/-! ## Sätze und Beispiele -/

/-- Ein Ereignis vom 10. März 2020: Die Monatsfrist berührt das Frühjahr 2020, eine sonst späte Zuleitung bleibt offen. -/
theorem meldebericht_2020 : meldeberichtRechtzeitig .ja ⟨2020, 3, 10⟩ ⟨2020, 5, 4⟩ = some .offen := by decide

/-- Meldebericht zum Ereignis vom 31. Jänner 2026: Ende 28. Februar (Samstag), verschoben Montag, 2. März. -/
theorem meldebericht_monat :
    meldeberichtRechtzeitig .ja ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = some .ja ∧
    meldeberichtRechtzeitig .ja ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    meldeberichtRechtzeitig .ja ⟨2026, 1, 31⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    meldeberichtRechtzeitig .ja ⟨2026, 1, 31⟩ ⟨2026, 3, 3⟩ = some .nein := by decide

/-- Ist offen, ob es ein meldepflichtiges Ereignis ist: innerhalb der Frist schadet das nicht, danach bleibt es offen. -/
theorem meldebericht_offen :
    meldeberichtRechtzeitig .offen ⟨2026, 1, 31⟩ ⟨2026, 2, 27⟩ = some .ja ∧
    meldeberichtRechtzeitig .offen ⟨2026, 1, 31⟩ ⟨2026, 4, 1⟩ = some .offen ∧
    meldeberichtRechtzeitig .nein ⟨2026, 1, 31⟩ ⟨2026, 2, 27⟩ = none := by decide

/-- Ein Brand genügt für den Untersuchungsbericht, ohne Ersuchen. -/
theorem brand_bericht : untersuchungsberichtNoetig ⟨2026, 12, 30⟩ .ja false .nein = some .ja := by decide

/-- Das Ersuchen der Behörde genügt allein. -/
theorem ersuchen_bericht : untersuchungsberichtNoetig ⟨2026, 12, 30⟩ .nein true .nein = some .ja := by decide

/-- Ohne Anlass kein Bericht. -/
theorem kein_anlass_bericht : untersuchungsberichtNoetig ⟨2026, 12, 30⟩ .nein false .nein = some .nein := by decide

/-- Weiterleitung: Erhalten am 15. April 2026, letzter Tag 15. Mai 2026. -/
theorem weiterleitung_grenze :
    weiterleitungRechtzeitig ⟨2026, 4, 15⟩ ⟨2026, 5, 15⟩ = some .ja ∧
    weiterleitungRechtzeitig ⟨2026, 4, 15⟩ ⟨2026, 5, 16⟩ = some .nein := by decide

/-- Sechs Jahre: am Jahrestag eingehalten, am Tag danach nicht. -/
theorem inspektion_sechs_jahre :
    inspektionsabstand ⟨2000, 6, 10⟩ ⟨2006, 5, 8⟩ = none ∧
    inspektionsabstand ⟨2022, 9, 1⟩ ⟨2028, 9, 1⟩ = some .ja ∧
    inspektionsabstand ⟨2022, 9, 1⟩ ⟨2028, 9, 2⟩ = some .nein := by decide

/-- Fällt der Jahrestag auf einen Sonntag (6. Juni 2027), ist bis zum Montag offen. -/
theorem grossuebung_sonntag :
    grossuebungsabstand ⟨2023, 6, 6⟩ ⟨2027, 6, 6⟩ = some .ja ∧
    grossuebungsabstand ⟨2023, 6, 6⟩ ⟨2027, 6, 7⟩ = some .offen ∧
    grossuebungsabstand ⟨2023, 6, 6⟩ ⟨2027, 6, 8⟩ = some .nein := by decide

/-- Jährliche Übung: bis zum Jahrestag ja, später im Folgejahr offen, im übernächsten Jahr nein. -/
theorem jaehrliche_uebung_grenzen :
    jaehrlicheUebung ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    jaehrlicheUebung ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = some .offen ∧
    jaehrlicheUebung ⟨2025, 3, 10⟩ ⟨2026, 12, 31⟩ = some .offen ∧
    jaehrlicheUebung ⟨2025, 3, 10⟩ ⟨2027, 1, 1⟩ = some .nein := by decide

/-- Von drei vergleichbaren, nahe liegenden Tunneln genügt die Übung in einem. -/
theorem gebiet_eine : grossuebungImGebiet .ja [true, false, false] = some .ja := by decide

/-- Sind die Tunnel nicht vergleichbar oder nicht nahe, braucht jeder seine. -/
theorem gebiet_einzeln : grossuebungImGebiet .nein [true, false] = some .nein := by decide

/-- Ohne Übung in keinem Tunnel ist es nie genug. -/
theorem gebiet_keine (w : Wertung) : grossuebungImGebiet w [false, false] = some .nein := by
  cases w <;> decide

/-- Hat jeder Tunnel die Übung, kommt es auf die Vergleichbarkeit nicht an. -/
theorem gebiet_alle (w : Wertung) : grossuebungImGebiet w [true, true] = some .ja := by
  cases w <;> decide

/-- Informationskampagnen: am fünften Jahrestag ja, danach im selben Jahr offen, im nächsten Jahr nein. -/
theorem kampagne_fuenf_jahre :
    kampagnenabstand ⟨2022, 5, 2⟩ ⟨2027, 4, 30⟩ = some .ja ∧
    kampagnenabstand ⟨2022, 5, 2⟩ ⟨2027, 6, 1⟩ = some .offen ∧
    kampagnenabstand ⟨2022, 5, 2⟩ ⟨2028, 1, 1⟩ = some .nein := by decide

/-- Berichtszeiträume: der erste bis 2007, dann 2008/2009, 2010/2011. -/
theorem berichtszeitraum_2009 :
    berichtszeitraum 2006 = some (2006, 2007) ∧ berichtszeitraum 2007 = some (2006, 2007) ∧
    berichtszeitraum 2008 = some (2008, 2009) ∧ berichtszeitraum 2009 = some (2008, 2009) ∧
    berichtszeitraum 2010 = some (2010, 2011) ∧ berichtszeitraum 2005 = none := by decide

/-- Jeder Zeitraum ab 2008 umfasst genau zwei Jahre und beginnt in einem geraden Jahr. -/
theorem berichtszeitraum_zwei_jahre (j : Nat) (h : 2008 ≤ j) (z : Nat × Nat) (hz : berichtszeitraum j = some z) :
    z.2 = z.1 + 1 ∧ z.1 % 2 = 0 ∧ z.1 ≤ j ∧ j ≤ z.2 := by
  have h1 : ¬ j < 2006 := by omega
  have h2 : ¬ j ≤ 2007 := by omega
  simp only [berichtszeitraum, h1, h2, ↓reduceIte, Option.some.injEq] at hz
  subst hz
  dsimp only
  omega

example : (2010, 2011).2 = (2010, 2011).1 + 1 ∧ (2010, 2011).1 % 2 = 0 ∧ (2010, 2011).1 ≤ 2011 ∧ 2011 ≤ (2010, 2011).2 :=
  berichtszeitraum_zwei_jahre 2011 (by decide) _ (by decide)

/-- Für 2026 ist bis 30. September 2028 zu berichten (Zeitraum 2026/2027); nicht für Tunnel abseits des Netzes. -/
theorem abgabe_2026 :
    berichtsabgabe true 2026 = some ⟨2028, 9, 30⟩ ∧ berichtsabgabe false 2026 = none := by decide

/-- Termin vor dem Ausgangstag: keine Antwort; am selben Tag eine. -/
theorem unmoegliche_reihenfolge :
    meldeberichtRechtzeitig .ja ⟨2026, 4, 10⟩ ⟨2026, 4, 9⟩ = none ∧
    meldeberichtRechtzeitig .ja ⟨2026, 4, 10⟩ ⟨2026, 4, 10⟩ = some .ja ∧
    weiterleitungRechtzeitig ⟨2026, 4, 15⟩ ⟨2026, 4, 14⟩ = none ∧
    weiterleitungRechtzeitig ⟨2026, 4, 15⟩ ⟨2026, 4, 15⟩ = some .ja ∧
    inspektionsabstand ⟨2026, 4, 15⟩ ⟨2026, 4, 14⟩ = none ∧
    inspektionsabstand ⟨2026, 4, 15⟩ ⟨2026, 4, 15⟩ = some .ja ∧
    grossuebungsabstand ⟨2026, 4, 15⟩ ⟨2026, 4, 14⟩ = none ∧
    grossuebungsabstand ⟨2026, 4, 15⟩ ⟨2026, 4, 15⟩ = some .ja ∧
    jaehrlicheUebung ⟨2026, 4, 15⟩ ⟨2026, 4, 14⟩ = none ∧
    jaehrlicheUebung ⟨2026, 4, 15⟩ ⟨2026, 4, 15⟩ = some .ja ∧
    kampagnenabstand ⟨2026, 4, 15⟩ ⟨2026, 4, 14⟩ = none ∧
    kampagnenabstand ⟨2026, 4, 15⟩ ⟨2026, 4, 15⟩ = some .ja := by decide

/-- Netztunnel: 30. April 2019 war der letzte Tag. -/
theorem konformitaet_netz :
    konformitaetRechtzeitig true ⟨2019, 4, 30⟩ = some .ja ∧
    konformitaetRechtzeitig true ⟨2019, 5, 1⟩ = some .nein := by decide

/-- Andere Tunnel: bis Ende 2028 ja, 2029 offen, ab 2030 nein. -/
theorem konformitaet_andere :
    konformitaetRechtzeitig false ⟨2028, 12, 31⟩ = some .ja ∧
    konformitaetRechtzeitig false ⟨2029, 1, 1⟩ = some .offen ∧
    konformitaetRechtzeitig false ⟨2029, 12, 31⟩ = some .offen ∧
    konformitaetRechtzeitig false ⟨2030, 1, 1⟩ = some .nein := by decide

/-- Grenztag 9. Mai 2006 und weit zurückliegende Termine. -/
example : inspektionsabstand ⟨2006, 5, 9⟩ ⟨2006, 5, 9⟩ = some .ja ∧
    grossuebungsabstand ⟨2006, 5, 9⟩ ⟨2006, 5, 9⟩ = some .ja ∧ grossuebungsabstand ⟨2006, 5, 8⟩ ⟨2006, 5, 8⟩ = none ∧
    jaehrlicheUebung ⟨2006, 5, 9⟩ ⟨2006, 5, 9⟩ = some .ja ∧ jaehrlicheUebung ⟨2006, 5, 8⟩ ⟨2006, 5, 8⟩ = none ∧
    hoechstabstand 4 ⟨1995, 1, 3⟩ ⟨2006, 6, 1⟩ = .nein := by decide +kernel

/-- Eine Monatsfrist, die vor dem Frühjahr 2020 endet, bleibt davon unberührt. -/
example : binnenEinemMonat ⟨2020, 1, 25⟩ ⟨2020, 3, 10⟩ = .nein := by decide +kernel

/-- Ereignis am 10. März 2020: am 23. Juni ist auch mit der Verlängerung nicht mehr rechtzeitig. -/
example : binnenEinemMonat ⟨2020, 3, 10⟩ ⟨2020, 6, 23⟩ = .nein := by decide +kernel

end AustrianLawLean.StrassentunnelSG.Manager
