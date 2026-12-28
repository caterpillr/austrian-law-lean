#!/usr/bin/env python3
"""Die Seite site/fristen.md gegen das Lean-Modul `Alltagsfristen/Uebersicht.lean` (Dauer, Beginn, freie Tage, Beispieldaten) und gegen die
hier festgehaltenen Texte und Belege: je Zeile Anlass, Folge, Paragraph, Dokumentnummern und Modulpfade, dazu Zahlen und Belege der Hinweise."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/fristen.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Alltagsfristen/Uebersicht.lean").read_text(encoding="utf-8")

AB_WANN = {
    "endeArbeitsverhaeltnis": "Ende des Arbeitsverhältnisses", "beginnErstesArbeitsverhaeltnis": "Beginn des ersten beitragspflichtigen Arbeitsverhältnisses",
    "todAnwartschaft": "Tod der versicherten Person",
    "beginnPflichtversicherung": "Beginn Ihrer Pflichtversicherung", "verstaendigungBeitragsende": "Verständigung über das Ende der Beitragspflicht",
    "erstmaligerBeginn": "erstmaliger Beginn der Pflichtversicherung oder Berufsausübung",
    "verfuegbarkeitSelbstaendige": "Zeitpunkt, ab dem Sie verfügen können",
    "zustellung": "Zustellung", "zustellungOderVerkuendung": "Zustellung oder mündliche Verkündung", "ausfertigung": "Datum der Ausfertigung",
    "kenntnisOderFreiheit": "Kenntnis, bei Behinderung deren Ende",
    "uebergabeMandat": "Übergabe oder Hinterlassen am Tatort", "bekanntgabe": "Bekanntgabe", "zustellungUrteil": "Zustellung des Urteils",
    "wegfallHindernis": "Wegfall des Hindernisses", "kenntnisStoerung": "Kenntnis der Störung",
    "verkuendung": "Verkündung; waren Sie nicht dabei: Verständigung", "erhaltWare": "Erhalt der Ware",
    "erkennenUndBelehrung": "Sie erkennen es und wurden schriftlich belehrt", "vertragOderInfo": "Vertragsschluss, oder später die Unterlagen",
    "uebergabeSache": "Übergabe", "kuendigungstermin": "rückwärts vom Kündigungstermin", "mietzinsvereinbarung": "Mietzinsvereinbarung",
    "zusage": "Ihre Zusage, frühestens mit Kopie und Belehrung", "zugangKuendigung": "Zugang der Kündigung",
    "zugangBeendigung": "Zugang der Kündigung oder Entlassung", "kenntnisEintritt": "Kenntnis vom Eintritt des Schadens",
    "urlaubsjahrEnde": "Ende des Urlaubsjahres", "anspruchErhebbar": "Tag, an dem Sie klagen konnten",
    "behebungsfristBeginn": "Beginn der festgesetzten Behebungsfrist", "benuetzungsbewilligung": "Benützungsbewilligung oder Räumung durch den Vorbenützer",
    "erwerbWohnung": "Erwerb der ersten gemeinsamen Wohnung",
    "kenntnisTatsachen": "Kenntnis der maßgebenden Tatsachen", "teilzeitBeginn": "rückwärts vom gewünschten Beginn",
    "karenzEnde": "rückwärts vom Ende der Karenz",
    "todArbeitnehmer": "Tod des Arbeitnehmers", "pensionsantritt": "Antritt der Pension oder Bezugsbeginn des Sonderruhegelds (bei der Invaliditätspension: Zuerkennung)",
    "auszahlungMaerz": "Auszahlungstermin, der 15. März nach dem Winter", "rueckwaertsBezug": "rückwärts vom Beginn des Bezugs", "endeKrankenversicherung": "Ende der Versicherung oder Mitversicherung", "ausscheidenPension": "Ausscheiden aus der Pflichtversicherung", "beginnGeringfuegig": "Beginn der geringfügigen Beschäftigung", "ablaufBeitragsmonat": "Ende des Beitragsmonats", "kenntnisScheidungsgrund": "Kenntnis des Scheidungsgrundes",
    "vertragsabschluss": "Vertragsabschluss", "kenntnisSchaden": "Kenntnis von Schaden und Schädiger",
    "rechnung": "Tag, an dem eine Rechnung möglich war", "nichtgebrauch": "erste Möglichkeit, das Recht auszuüben",
    "rechtskraft": "Eintritt der Rechtskraft",
    "aufforderungAbholen": "Zustellung der Aufforderung zum Abholen",
    "hinterlegungKennzeichen": "Hinterlegung der Kennzeichentafeln",
    "autoErstmalsHier": "Tag, an dem das Auto zum ersten Mal nach Österreich kam",
    "pickerlNichtBestanden": "Tag der Prüfung",
    "aufforderungPraemie": "Aufforderung zur Zahlung, frühestens ab Vertragsschluss",
    "zusendungSchreibenKasse": "Zusendung des Schreibens (ob Absenden oder Ankommen zählt, ist offen)",
    "mahnung": "Zugang der Mahnung",
    "ablehnung": "Zugang der begründeten Ablehnung",
    "faelligkeit": "Fälligkeit der Leistung",
    "anschlag": "Anschlag des Beschlusses im Haus",
    "mietende": "Ihre Kündigung oder die Einigung über das Mietende",
    "rueckstellung": "Rückgabe der Wohnung",
    "entbindung": "Geburt",
    "geburtstermin": "rückwärts vom errechneten Geburtstermin",
    "rechtskraftScheidung": "Rechtskraft der Scheidung",
    "anordnung": "Anordnung durch die Polizei",
    "beginnMassnahme": "Beginn der Maßnahme", "endeMassnahme": "Ende der Maßnahme",
    "antragsmonat": "rückwärts vom Beginn des Monats, in dem Sie den Antrag stellen",
    "bekanntwerden": "Tag, an dem Sie davon erfahren",
    "todBeamten": "Tod des Beamten",
    "voraussetzungErfuellt": "Tag, an dem die Voraussetzungen erfüllt sind",
    "jahresende": "Ende des Veranlagungsjahres", "geschaeftsjahrEnde": "Ende des Geschäftsjahrs",
    "anordnungNachschulung": "Anordnung der Nachschulung", "anordnungStufen": "Anordnung, die fehlenden Stufen zu machen", "erteilung": "Erteilung der Lenkberechtigung",
    "bestandeneTheorie": "bestandene Theorieprüfung", "letzteMotorradEinheit": "letzte Unterrichtseinheit aus der Ausbildung für A2 oder A", "aushaendigung": "Aushändigung", "abhandenkommen": "Abhandenkommen", "praktischePruefung": "praktische Fahrprüfung", "ablaufBefristung": "Ablauf der Befristung",
    "stichtag": "Stichtag der Wahl", "rueckwaertsWahltag": "rückwärts vom Wahltag", "rueckwaertsPruefungstag": "rückwärts vom Prüfungstag",
    "ausfertigungGutachten": "Ausfertigung des Gutachtens", "ablaufBefundfrist": "Ablauf der Frist für die Untersuchung",
    "wohnsitzbegruendung": "Begründung des Wohnsitzes", "einreise": "Einreise", "behoerdlicheEntscheidung": "Entscheidung der Behörde",
    "ausscheiden": "Ausscheiden aus Bundesheer oder Heeresverwaltung", "ausscheidenFachverwendung": "Ausscheiden aus der Fachverwendung beim Verteidigungsministerium", "letztePruefung": "Letzte Prüfung", "ausscheidenSicherheitsvertrauensperson": "Ablauf der Funktionsperiode, Abberufung, Rücktritt, Ende des Arbeitsverhältnisses oder mehr als acht Wochen Verhinderung", "arbeitsunfall": "Unfall (das Gesetz nennt den Beginn nicht)", "letzteAuffrischung": "Kurs oder letzte Auffrischung", "verstaendigungProbe": "Verständigung, dass die Probe nicht entspricht", "bekanntgabeReservierung": "Bekanntgabe der Reservierung", "ersteZuweisungWunschkennzeichen": "Erste Zuweisung oder Bekanntgabe der Reservierung; danach je 15 Jahre", "erteilungBewilligung": "Erteilung der Bewilligung",
    "schriftlicherAntrag": "Schriftlicher Antrag", "kenntnisVomSchaden": "Kenntnis vom Schaden",
    "verstaendigungRueckuebereignung": "Verständigung vom Verfahren (Lesart, das Gesetz nennt den Beginn nicht)",
    "rueckuebereignungsAnlass": "Ablauf der Ausführungsfrist, Erlöschen der Baubewilligung oder Fertigstellung (10 Jahre: rechtskräftiger Ausspruch der Enteignung)",
    "letzteMessung": "Letzte Messung",
    "letzteUntersuchung": "Letzte Untersuchung", "letzteUnterweisung": "Letzte Unterweisung", "letzteUebung": "Letzte Übung", "letzteBegehung": "Letzte Begehung", "mitteilungArbeitsinspektorat": "Mitteilung des Arbeitsinspektorats", "beginnUnterbrechung": "Beginn der Unterbrechung",
    "widerrufZivildienst": "Widerruf", "eintrittZivildienstpflicht": "Eintritt der Zivildienstpflicht",
    "einlangenSperre": "Einlangen Ihrer Sperrerklärung bei der Behörde", "einlangenAnsuchen": "Einlangen Ihres Ansuchens",
    "letzteKursbestaetigung": "letzte Bestätigung, sonst Bestellung", "fortbildungsfristBeginn": "Bestellung oder Ende der letzten Frist (im Gesetz nicht genannt)",
    "leistungOderAenderung": "Leistungserbringung oder Änderung",
}
FREI = {
    "auchHeiligabend": "nächster Werktag, auch nach dem 24.12.", "ohneHeiligabend": "nächster Werktag, der 24.12. zählt",
    "ruht": "nächster Werktag; Pause im Sommer und zu Weihnachten nur in manchen Verfahren", "keine": "rückt nicht",
    "nichtErfasst": "hier nicht geprüft, früher handeln", "offen": "nicht sicher, früher handeln",
}
EINHEIT = {"tage": ("Tag", "Tage"), "wochen": ("Woche", "Wochen"), "monate": ("Monat", "Monate"), "jahre": ("Jahr", "Jahre")}
# Je Zeile: Kennung, Anlass, Versäumt-Zelle, Linktexte (Paragraph), Dokumentnummern, Modulpfade. Dauer, Beginn und freie Tage stehen nur
# im Modul. Wer eine Zeile ändert, ändert sie hier mit.
SOLL = [
    ("bescheidbeschwerde", "Beschwerde gegen einen Bescheid an das Verwaltungsgericht", "Wiedereinsetzung",
     "§ 7 VwGVG", "NOR40235305", "VwGVG/Beschwerde"),
    ("polizeibeschwerde", "Beschwerde gegen Zwang oder Verhalten der Polizei", "Wiedereinsetzung",
     "§ 88 SPG", "NOR40154257", "SPG/Beschwerde"),
    ("einspruchStrafverfuegung", "Einspruch gegen eine Strafverfügung", "Die Strafe wird vollstreckt; Wiedereinsetzung",
     "§ 49 VStG", "NOR40205647", "VStG/Strafverfahren"),
    ("anonymverfuegung", "Anonymverfügung bezahlen", "Sie wird gegenstandslos, die Behörde ermittelt weiter",
     "§ 49a VStG", "NOR40280810", "VStG/Strafverfahren"),
    ("organmandat", "Organstrafverfügung bezahlen", "Gilt als verweigert, es folgt eine Anzeige",
     "§ 50 VStG", "NOR40280811", "VStG/Strafverfahren"),
    ("vorstellung", "Vorstellung gegen einen Mandatsbescheid", "Wiedereinsetzung",
     "§ 57 AVG", "NOR40280800", "AVG/Erlassung"),
    ("vorlageantrag", "Vorlageantrag gegen eine Beschwerdevorentscheidung", "Wiedereinsetzung",
     "§ 15 VwGVG", "NOR40235309", "VwGVG/Vorverfahren"),
    ("sozialhilfeBeschwerdeBgld", "Burgenland: Beschwerde gegen einen Bescheid über Sozialhilfe (bei der zuständigen Behörde)", "Wiedereinsetzung",
     "§ 43 Bgld. SHG 2024", "LBG40026485", "BgldSHG/Verfahren"),
    ("sozialhilfeBescheidBgld", "Burgenland: schriftlichen Bescheid verlangen, wenn eine einmalige Leistung Ihren Bedarf deckt oder Ihre Sozialhilfe erhöht, verringert, gekürzt oder eingestellt wurde (bei Leistungen mit Rechtsanspruch)",
     "Die Behörde muss keinen Bescheid mehr erlassen", "§ 42 Bgld. SHG 2024", "LBG40026484", "BgldSHG/Verfahren"),
    ("finanzamtBeschwerde", "Beschwerde gegen einen Bescheid des Finanzamts", "Wiedereinsetzung (§ 308 BAO)",
     "§ 245 BAO", "NOR40145084", "BAO/Beschwerde"),
    ("finanzamtVorlage", "Vorlageantrag an das Bundesfinanzgericht", "Wiedereinsetzung (§ 308 BAO)",
     "§ 264 BAO", "NOR40189978", "BAO/Beschwerde"),
    ("arbeitnehmerveranlagung", "Arbeitnehmerveranlagung beantragen", "Der Antrag ist verspätet",
     "§ 41 EStG", "NOR40274881", "EStG/Veranlagung"),
    ("geldstrafeZahlen", "Verwaltungsstrafe bezahlen, wenn sie rechtskräftig ist", "Mahnung, dann wird vollstreckt",
     "§ 54b VStG", "NOR40280812", "VStG/GeldstrafenKosten54b"),
    ("lenkerauskunft", "Schriftlich gefragt, wer Ihr Auto gelenkt hat: Lenkerauskunft geben", "Geldstrafe bis 10 000 Euro",
     "§ 103 KFG", "NOR40253991", "KFG/Lenkerauskunft"),
    ("abschleppen", "Abgeschlepptes Auto abholen (ohne Kennzeichen, weggeworfen oder aus der Abschleppzone: nur 2 Monate)", "Das Auto kann dem Straßenerhalter gehören",
     "§ 89a StVO", "NOR40245692", "StVO/Abschleppen"),
    ("kennzeichenHinterlegt", "Hinterlegte Kennzeichen wieder abholen oder neu hinterlegen", "Die Zulassung ist erloschen",
     "§ 52 KFG", "NOR40180865", "KFG/Kennzeichentafeln"),
    ("auslandskennzeichen", "Auto mit ausländischem Kennzeichen in Österreich zulassen, wenn Sie hier wohnen", "Fahren ist verboten, Kennzeichen und Zulassungsschein sind abzuliefern",
     "§ 82 KFG", "NOR40277038", "KFG/AuslaendischesKennzeichen"),
    ("pickerlMangel", "Beim Pickerl durchgefallen (schwerer Mangel): Auto reparieren und neu prüfen lassen", "Fahren ist verboten; gilt das alte Pickerl kürzer, schon früher",
     "§ 57a KFG", "NOR40279590", "KFG/Pickerlpruefung"),
    ("fahrtschreiberPruefen", "Fahrtschreiber im Bus oder schweren Lkw prüfen lassen (nach Einbau, Reparatur oder anderem Reifenumfang erneut)", "Strafe möglich; den Nachweis müssen Sie beim Pickerl vorlegen",
     "§ 24 KFG", "NOR40279607", "KFG/TachoUndKilometerstand"),
    ("kraftstoffprobe", "Ihre Kraftstoffprobe hat nicht entsprochen (Tankstelle, Händler): Vergleichsmenge für eine eigene Untersuchung abholen", "Danach ist die Vergleichsmenge nicht mehr sicher erhältlich",
     "§ 11 KFG", "NOR40277002", "KFG/Kraftstoffe"),
    ("wunschkennzeichenZahlen", "Wunschkennzeichen reserviert: die 200 Euro zahlen", "Der Antrag gilt als zurückgezogen",
     "§ 48a KFG", "NOR40277029", "KFG/Kennzeichen"),
    ("wunschkennzeichenVerlaengern", "Wunschkennzeichen verlängern (Antrag frühestens sechs Monate vor dem Ende)", "Das Recht auf das Kennzeichen erlischt",
     "§ 48a KFG", "NOR40277029", "KFG/Kennzeichen"),
    ("steuerNachzahlung", "Nachzahlung aus einem Steuerbescheid", "Säumniszuschlag",
     "§ 210 BAO", "NOR40013957", "BAO/Saeumnis"),
    ("finanzAufhebung", "Falschen Finanzamtsbescheid ohne Beschwerde aufheben lassen (Antrag)", "Die Aufhebung ist in der Regel nicht mehr möglich",
     "§ 299 BAO + § 302", "NOR40145131 NOR40145133", "BAO/Aufhebung299"),
    ("schulwiderspruch", "Entscheidung der Schule bekämpfen, etwa kein Aufsteigen oder eine nicht bestandene Prüfung (Widerspruch)", "Die Entscheidung der Schule bleibt",
     "§ 71 SchUG + § 74", "NOR40256599 NOR12124161", "SchUG/Widerspruch"),
    ("schulbeschwerde", "Wiederholungsprüfung nicht bestanden, Widerspruch abgewiesen: Beschwerde an das Verwaltungsgericht", "Der Bescheid wird rechtskräftig",
     "§ 73 SchUG", "NOR40273733", "SchUG/Entscheidungsfristen"),
    ("nachschulung", "In der Probezeit angeordnete Nachschulung machen", "Die Lenkberechtigung wird bis zur Nachschulung entzogen",
     "§ 4 FSG", "NOR40277333", "FSG/Probezeit4"),
    ("zweitePhaseB", "Alle Stufen der zweiten Ausbildungsphase machen (B)", "Verständigung; nach 4 Monaten Nachfrist Anordnung und ein Jahr mehr Probezeit",
     "§ 4c FSG", "NOR40277400", "FSG/Mehrphasen4a"),
    ("zweitePhaseMotorrad", "Alle Stufen der zweiten Ausbildungsphase machen (Motorrad)", "Verständigung; nach 4 Monaten Nachfrist Anordnung und ein Jahr mehr Probezeit",
     "§ 4c FSG", "NOR40277400", "FSG/Mehrphasen4a"),
    ("stufenAnordnung", "Fehlende Stufen der zweiten Ausbildungsphase nach der Anordnung machen", "Die Lenkberechtigung wird bis zur Absolvierung entzogen",
     "§ 4c FSG", "NOR40277400", "FSG/Mehrphasen4a"),
    ("theoriepruefung", "Praktische Fahrprüfung nach bestandener Theorieprüfung ablegen", "Die Theorieprüfung ist neu abzulegen",
     "§ 11 FSG", "NOR40277401", "FSG/Pruefung"),
    ("code111Anrechnung", "Einheiten aus der Ausbildung für A2 oder A auf den Code 111 (kleine Motorräder mit B) anrechnen lassen; bis wann die 18 Monate reichen müssen, ist nicht gesagt, mit einem Antrag innerhalb dieser Zeit sind Sie in jedem Fall rechtzeitig", "Die Einheiten werden nicht mehr angerechnet",
     "§ 7 FSG-DV", "NOR40228843", "FSGDV/MotorradAusbildung7"),
    ("pruefungsabsage", "Praktische Fahrprüfung absagen: bis 12 Uhr am Tag vorher, bei Fahrschule, Behörde oder Prüfungsstelle", "Die halbe Prüfungsgebühr ist trotzdem zu zahlen",
     "§ 15 FSG-PV", "NOR40156564", "FSGPV/Pruefungsgebuehr15"),
    ("vorlaeufigerFuehrerschein", "Mit dem vorläufigen Führerschein fahren (nur in Österreich, mit Lichtbildausweis)", "Er gilt nicht mehr; die Frist kann nicht verlängert werden",
     "§ 13 FSG", "NOR40277339", "FSG/Pruefung"),
    ("verlustBestaetigung", "Mit der Bestätigung der Verlustanzeige statt des Führerscheins fahren (in Österreich; ob sie im Ausland genügt, sagt das Gesetz nicht; nur solange der neue nicht ausgestellt ist)", "Sie dürfen ohne Führerschein nicht mehr fahren",
     "§ 14 FSG", "NOR40277402", "FSG/Meldungen"),
    ("feststellungsbescheid", "Feststellungsbescheid über einen Führerschein mit Befristung, Beschränkung oder Auflage beantragen", "Kein Bescheid mehr auf Antrag",
     "§ 13 FSG", "NOR40277339", "FSG/Pruefung"),
    ("weiterfahrenBefristung", "Nach Ablauf der Befristung weiterfahren (Antrag vorher gestellt, Verspätung nicht Ihre Schuld, nur in Österreich; ein abweisender Bescheid beendet das früher)", "Sie dürfen nicht mehr fahren",
     "§ 8 FSG", "NOR40277336", "FSG/Gesundheit8"),
    ("gutachtenAlter", "So alt darf das ärztliche Gutachten höchstens sein, wenn die Behörde entscheidet", "Sie brauchen ein neues Gutachten",
     "§ 8 FSG", "NOR40277336", "FSG/Gutachten"),
    ("kontrollbefund", "Befund der vorgeschriebenen ärztlichen Kontrolluntersuchung vorlegen (Woche nach der gesetzten Frist)", "Die Auflage gilt als nicht eingehalten; die Verkehrszuverlässigkeit steht in Frage",
     "§ 7 FSG", "NOR40236370", "FSG/Zuverlaessigkeit7"),
    ("auslandsFuehrerschein", "Nach dem Umzug nach Österreich mit einem Führerschein aus einem Nicht-EWR-Staat fahren (mit Verlängerung durch die Behörde 12 Monate)", "Sie dürfen nicht mehr fahren; Verwaltungsübertretung. Ausgenommen: Vertriebene aus der Ukraine mit vorübergehendem Schutz und Inhaber einer Legitimationskarte",
     "§ 23 FSG", "NOR40277411", "FSG/AuslaendischerFuehrerschein23"),
    ("auslandsFuehrerscheinEinreise", "Ohne Wohnsitz in Österreich mit einem Führerschein aus einem Nicht-EWR-Staat fahren", "Sie dürfen nicht mehr fahren. Ausgenommen: Vertriebene aus der Ukraine mit vorübergehendem Schutz und Inhaber einer Legitimationskarte",
     "§ 23 FSG", "NOR40277411", "FSG/AuslaendischerFuehrerschein23"),
    ("auslandsFuehrerscheinLkw", "Nach dem Umzug nach Österreich mit einem ausländischen Führerschein für Lkw oder Bus (C, D) aus einem EWR-Staat fahren", "Diese Klassen enden (früher, wenn der Führerschein früher endet)",
     "§ 20 FSG", "NOR40277410", "FSG/Lastwagen20"),
    ("fuehrerscheinAblauf", "Gültigkeit des Führerscheins (Auto, Motorrad, Moped); die Lenkberechtigung bleibt", "Der Führerschein ist abgelaufen; in Österreich dürfen Sie weiterfahren, außer eine andere Befristung ist abgelaufen",
     "§ 17a FSG", "NOR40277407", "FSG/Gueltigkeit17a"),
    ("lenkberechtigungLkw", "Lenkberechtigung für Lkw oder Bus (C, D) verlängern", "Die Berechtigung endet",
     "§ 17a FSG", "NOR40277407", "FSG/Gueltigkeit17a"),
    ("internationalFuehrerschein", "Gültigkeit des internationalen Führerscheins nach dem Wiener Übereinkommen (ausgestellt ab dem 1. September 2026)", "Er gilt nicht mehr; nach den Übereinkommen von Paris und Genf schon nach einem Jahr. Wurde Ihr Schein vor dem 1. September 2026 ausgestellt, galt er nach altem Recht nur ein Jahr; ob er seither wieder gilt, ist offen",
     "§ 33 FSG", "NOR40277415", "FSG/AndereDokumente32"),
    ("heeresFuehrerschein", "Mit dem Heeresführerschein den zivilen Führerschein beantragen", "Kein Antrag mehr mit dem Heeresführerschein",
     "§ 22 FSG", "NOR40277347", "FSG/Heer22"),
    ("heeresFahrlehrer", "Als Heeresfahrlehrer die zivile Fahrlehrberechtigung beantragen (Heeresfahrschullehrer brauchen dafür noch ein Ausbildungsmodul)", "Kein Antrag mehr ohne die gewöhnliche Ausbildung",
     "§ 116 KFG", "NOR40279601", "KFG/Fahrlehrer"),
    ("uebungsfahrten", "Übungsfahrten mit Vater, Mutter oder einem anderen eingetragenen Begleiter, auch L17 (im Bescheid kann weniger stehen)", "Sie dürfen nicht mehr üben; für denselben Führerschein gibt es keine zweite Bewilligung",
     "§ 122 KFG", "NOR40251928", "KFG/Uebungsfahrten"),
    ("spitalRueckstandTirol", "Offene Rechnung eines Spitals in Tirol: Einspruch gegen den Rückstandsausweis (amtliche Aufstellung der Schuld, gegen Patient oder Begleitperson)", "Der Ausweis kann zwangsweise eingetrieben werden",
     "§ 43 Tir KAG", "LTI40043619", "TirKAG/Gebuehren"),
    ("jagdpachtBgld", "Burgenland: als Grundeigentümer den Anteil am Jagdpachtgeld abholen (mit wichtigem Grund bis drei Monate länger)", "Der Anteil kann nicht mehr abgeholt werden",
     "§ 50 Bgld. JagdG", "LBG40026684", "BgldJagdG/Pachtbetrag"),
    ("waehlerverzeichnisBerichtigung", "Nationalratswahl: Sie fehlen im Wählerverzeichnis oder stehen falsch darin (Berichtigungsantrag bei der Gemeinde, solange das Verzeichnis aufliegt)", "Wer nicht im Verzeichnis steht, kann nicht wählen",
     "§ 28 NRWO", "NOR40188340", "NRWO/Waehlerverzeichnis"),
    ("waehlerverzeichnisBeschwerde", "Nationalratswahl: Beschwerde gegen die Entscheidung über das Wählerverzeichnis (schriftlich bei der Gemeinde)", "Die Entscheidung bleibt bestehen",
     "§ 32 NRWO", "NOR40152564", "NRWO/Waehlerverzeichnis"),
    ("wahlkarteAntrag", "Nationalratswahl: Wahlkarte schriftlich beantragen (mündlich bis zum zweiten Tag vorher, 12 Uhr; zur Briefwahl muss sie am Wahltag bis 17 Uhr einlangen)", "Mündlich geht es noch bis zum zweiten Tag vorher",
     "§ 39 NRWO", "NOR40250834", "NRWO/Wahlkarte"),
    ("zivildienstWiderruf", "Zivildiensterklärung widerrufen", "Erst wieder, wenn der Dienst vorzeitig endet; nach vollständig geleistetem Zivildienst nicht mehr",
     "§ 6 ZDG", "NOR40211696", "ZDG/Widerruf"),
    ("zivildienstAufnahme", "Zivildienst: für den Polizeidienst aufgenommen werden und die Aufnahme nachweisen", "Ohne Aufnahme sind Sie wieder zivildienstpflichtig; ob ein fehlender Nachweis allein genügt, ist offen",
     "§ 6b ZDG", "NOR40211679", "ZDG/Erloeschen"),
    ("zivildienstErklaerungSperre", "Nach einem Widerruf wieder eine Zivildiensterklärung abgeben", "Bis dahin ruht dieses Recht",
     "§ 6 ZDG", "NOR40211696", "ZDG/Widerruf"),
    ("waffenverbotZivildienst", "Zivildienstpflichtige: Waffenverbot", "Bis dahin dürfen Sie bestimmte Waffen nicht erwerben oder besitzen und keine Schusswaffen führen; Ausnahmen sind möglich",
     "§ 5 ZDG", "NOR40263248", "ZDG/Zivildiensterklaerung"),
    ("wettenSelbstsperre", "Wien: Selbstsperre für Wetten aufheben lassen (frühestens)", "Vorher gibt es keine Aufhebung, danach nur auf Ihr Verlangen",
     "§ 19 Wiener Wettengesetz", "LWI40012705", "WrWettG/Spielerschutz"),
    ("zufahrtBurgenland", "Burgenland: auf die Zustimmung zu einer Zufahrt an eine Straße warten", "Schweigen ist keine Zustimmung; Sie können dann bei der Behörde eine Ausnahmebewilligung beantragen",
     "§ 35 Bgld. Straßengesetz", "LBG40007624", "BgldStrG/Benuetzung"),
    ("stmkJagdschutzKurs", "Jagdschutzorgan in der Steiermark: der Behörde eine Bestätigung über einen Weiterbildungskurs der letzten fünf Jahre vorlegen", "Die Bestellung erlischt",
     "§ 34 Stmk JagdG", "LST40032039", "StmkJagdG/Jagdschutz"),
    ("tirJagdschutzFortbildung", "Jagdschutzorgan in Tirol: mindestens sechs Stunden Fortbildung besuchen (bei triftigen Gründen kann die Behörde verlängern)", "Die Bestellung ist zu widerrufen",
     "§ 33a TJG + § 34", "LTI40051032 LTI40052254", "TirJagdG/Jagdschutz"),
    ("gemeindegutBeitrag", "Tirol: den in Rechnung gestellten Beitrag für das Gemeindegut zahlen (nicht bei Gemeindegut, das als Agrargemeinschaft reguliert ist)", "Der Betrag ist rückständig; die Bestimmung nennt keine eigene Folge",
     "§ 72 TGO", "LTI40033545", "TirGO/Gemeindegut"),
    ("ooeZaunZustimmung", "Oberösterreich: auf die Zustimmung zu Zaun, Hecke oder anderem Bauwerk neben der Straße warten", "Schweigen ist keine Zustimmung; danach entscheidet die Behörde mit Bescheid",
     "§ 18 Oö. Straßengesetz", "LOO40024696", "OoeStrG/Bauwerksverfahren"),
    ("zahlungsbefehl", "Einspruch gegen einen Zahlungsbefehl", "Der Zahlungsbefehl kann vollstreckt werden; Wiedereinsetzung",
     "§ 248 ZPO", "NOR40030230", "ZPO/Notfristen464"),
    ("klagebeantwortung", "Klagebeantwortung", "Versäumungsurteil auf Antrag der Gegenseite",
     "§ 230 ZPO", "NOR40030213", "ZPO/Klage226"),
    ("versaeumungWiderspruch", "Widerspruch gegen ein Versäumungsurteil, weil die Klagebeantwortung fehlte", "Das Urteil bleibt; Wiedereinsetzung",
     "§ 397a ZPO", "NOR40030256", "ZPO/Versaeumungsurteil396"),
    ("berufung", "Berufung gegen ein Urteil", "Das Urteil wird rechtskräftig; Wiedereinsetzung",
     "§ 464 ZPO", "NOR12039811", "ZPO/Notfristen464"),
    ("rekurs", "Rekurs gegen einen Beschluss (Regelfall)", "Wiedereinsetzung",
     "§ 521 ZPO", "NOR40105052", "ZPO/Rekursverfahren521"),
    ("wiedereinsetzung", "Wiedereinsetzung beantragen", "Es bleibt bei der Säumnis",
     "§ 148 ZPO", "NOR12020281", "ZPO/VersaeumungWiedereinsetzung"),
    ("besitzstoerung", "Besitzstörung einklagen", "Die Besitzstörungsklage ist verspätet",
     "§ 454 ZPO", "NOR12020595", "ZPO/Besitzstoerung454"),
    ("strafurteil", "Strafurteil: Berufung oder Nichtigkeitsbeschwerde anmelden", "Das Rechtsmittel ist verloren",
     "§ 284 StPO + § 466", "NOR40267192 NOR40267205", "StPO/Beendigung"),
    ("exekutionEinspruch", "Einspruch gegen eine vereinfacht bewilligte Exekution (Titel fehlt oder passt nicht)", "Einspruch nicht mehr möglich",
     "§ 54c EO", "NOR40234037", "EO/Bewilligungsverfahren54b"),
    ("exekutionRekurs", "Rekurs gegen einen Beschluss im Exekutionsverfahren (Regelfall)", "Der Rekurs ist verspätet",
     "§ 65 EO", "NOR40234042", "EO/Rekurs65"),
    ("onlineKauf", "Rücktritt beim Online-Kauf und beim Vertrag außerhalb der Geschäftsräume", "Ohne Belehrung läuft die Frist länger",
     "§ 11 FAGG", "NOR40162337", "FAGG/Ruecktrittsfrist"),
    ("ruecktrittUmstaende", "Rücktritt, weil ein Umstand ausbleibt, den der Unternehmer als wahrscheinlich dargestellt hat (etwa eine Förderung)", "Rücktritt nicht mehr möglich",
     "§ 3a KSchG", "NOR40204683", "KSchG/RuecktrittFristende"),
    ("kreditRuecktritt", "Rücktritt vom Verbraucherkredit (nicht Wohnkredit)", "Ohne Unterlagen läuft die Frist länger",
     "§ 25 VKrG", "NOR40278371", "VKrG/Verbraucherkredit"),
    ("gewaehrleistungWare", "Gewährleistung bei einer Ware (Verbraucherkauf)", "Rechte verjähren",
     "§ 10 VGG + § 28", "NOR40279639 NOR40237889", "VGG/Frist"),
    ("gewaehrleistungImmobilie", "Gewährleistung bei Haus oder Wohnung, auch bei Arbeiten daran (etwa Heizung, Fliesen)", "Rechte verjähren",
     "§ 933 ABGB", "NOR40237220", "ABGB/VerjaehrungHemmung"),
    ("gewaehrleistungSonstige", "Gewährleistung bei Reparaturen beweglicher Sachen und beim Kauf von Privat", "Rechte verjähren",
     "§ 933 ABGB", "NOR40237220", "ABGB/VerjaehrungHemmung"),
    ("grundverkehrAntrag", "Genehmigung für gekauften Acker oder Wald beantragen, wenn der Kauf eine braucht, in Kärnten und Oberösterreich (Burgenland und Niederösterreich: 3 Monate)",
     "Geldstrafe möglich; den Antrag rasch nachholen",
     "§ 9 K-GVG + § 10 Oö. GVG + § 28 Bgld. GVG + § 10 NÖ GVG",
     "LKT40016620 LOO40025107 LBG40007721 LNO40088270", "KGVG/Verfahren OoeGVG/Verfahren BglGVG/Verfahren NoeGVG/Verfahren"),
    ("versRuecktritt", "Vom Versicherungsvertrag zurücktreten (Lebensversicherung: 30 Tage; online oder telefonisch abgeschlossen gilt anderes)", "Rücktritt nicht mehr möglich",
     "§ 5c VersVG", "NOR40279617", "VersVG/Beendigung"),
    ("erstpraemie", "Erste Prämie bezahlen (Polizze erhalten, Versicherung hat zur Zahlung aufgefordert und auf die Folgen hingewiesen)", "Rücktritt der Versicherung, kein Schutz",
     "§ 38 VersVG", "NOR12037672", "VersVG/Praemienverzug"),
    ("folgepraemie", "Laufende Prämie nach der Mahnung bezahlen (Frist laut Mahnung, mindestens; Gebäude-Feuer: mindestens 1 Monat)", "Kein Schutz, die Versicherung darf kündigen",
     "§ 39 VersVG", "NOR12037674", "VersVG/Praemienverzug"),
    ("versKlage", "Versicherung klagen, die schriftlich begründet abgelehnt und auf die Frist hingewiesen hat (nur noch bis Mai 2027; dann unsicher, früher klagen)", "Die Versicherung muss nicht zahlen",
     "§ 12 VersVG", "NOR40138454", "VersVG/Verjaehrung"),
    ("versVerjaehrung", "Geld aus einem Versicherungsvertrag einfordern", "Der Anspruch ist verjährt",
     "§ 12 VersVG", "NOR40138454", "VersVG/Verjaehrung"),
    ("selbstKrankenNahtlos", "Nach dem Ende der Krankenversicherung oder Mitversicherung die Selbstversicherung beantragen, damit sie nahtlos anschließt (Antrag bei der Österreichischen Gesundheitskasse; nicht nach einer Versicherung oder Mitversicherung nach GSVG oder BSVG)", "Die Versicherung beginnt erst am Tag nach dem Antrag",
     "§ 16 ASVG", "NOR40275015", "ASVG/FreiwilligeVersicherung16"),
    ("weiterPensionAntrag", "Sich nach dem Ausscheiden in der Pensionsversicherung weiterversichern (möglich bis zum Ende des sechsten Monats; mit 60 Versicherungsmonaten jederzeit)", "Die Weiterversicherung ist nicht mehr möglich",
     "§ 17 ASVG", "NOR40211020", "ASVG/FreiwilligeVersicherung16"),
    ("selbstGeringfuegigAntrag", "Erstmals bei geringfügiger Beschäftigung die Selbstversicherung beantragen, damit sie ab dem ersten Tag gilt (ohne Dienstleistungsscheck)", "Die Versicherung beginnt erst am Tag nach dem Antrag",
     "§ 19a ASVG", "NOR40088140", "ASVG/FreiwilligeVersicherung16"),
    ("beitragGeringfuegig", "Bei der Selbstversicherung wegen geringfügiger Beschäftigung den Monatsbeitrag zahlen (nach dem Ablauf des Monats, für den er gilt)", "Die Versicherung endet mit dem letzten bezahlten Monat",
     "§ 19a ASVG", "NOR40088140", "ASVG/FreiwilligeVersicherung16"),
    ("mieterKuendigung", "Kündigung bei monatlicher Miete (wenn nichts anderes vereinbart ist): so lange vor dem Kündigungstermin zustellen", "Zu diesem Termin ist es zu spät",
     "§ 560 ZPO", "NOR12020706", "ZPO/Aufkuendigung560"),
    ("aufkuendigungEinwendungen", "Einwendungen gegen eine gerichtliche Aufkündigung", "Die Aufkündigung wird rechtskräftig; Wiedereinsetzung",
     "§ 562 ZPO", "NOR12039902", "ZPO/Aufkuendigung560"),
    ("mietzinsUeberpruefung", "Zu hohen Mietzins überprüfen lassen", "Die Unwirksamkeit kann nicht mehr geltend gemacht werden",
     "§ 16 MRG", "NOR40273694", "MRG/Mietzins"),
    ("wohnungszusage", "Wohnung oder Haus am Tag der ersten Besichtigung zugesagt: zurücktreten", "Rücktritt nicht mehr möglich",
     "§ 30a KSchG", "NOR40162138", "KSchG/Immobiliengeschaefte"),
    ("wegBeschluss", "Beschluss der Wohnungseigentümer anfechten (Formfehler, Gesetzwidrigkeit, fehlende Mehrheit)", "Der Beschluss bleibt",
     "§ 24 WEG", "NOR40240614", "WEG/Minderheit"),
    ("wegVerwaltung", "Beschluss über eine außerordentliche Verwaltung bekämpfen (nicht vorher verständigt: 6 Monate)", "Der Beschluss bleibt",
     "§ 29 WEG", "NOR40240617", "WEG/Minderheit"),
    ("mietErsatz", "Als Mieter Ersatz für wesentliche Verbesserungen (Heizung, Bad) beim Vermieter schriftlich mit Rechnungen anzeigen", "Kein Ersatz mehr",
     "§ 10 MRG", "NOR40080532", "MRG/VeraenderungErsatz"),
    ("mieterAufwand", "Als Mieter eigene Ausgaben einklagen, die der Vermieter hätte tragen müssen oder die ihm nützen", "Der Anspruch ist verloren",
     "§ 1097 ABGB", "NOR12018826", "ABGB/BestandGebrauch"),
    ("vermieterSchaden", "Als Vermieter Schäden an der Wohnung einklagen", "Der Anspruch ist verloren",
     "§ 1111 ABGB", "NOR12018840", "ABGB/BestandGebrauch"),
    ("stmkBezug", "Geförderte Wohnung in der Steiermark beziehen und die bisherige binnen sechs Monaten danach aufgeben (bei wichtigen Gründen kann die Frist zum Beziehen verlängert werden)", "Kündigung des Förderungsdarlehens",
     "§ 13 Stmk WFG + § 2", "LST40014114 LST40034350", "StmkWFG/Kuendigung"),
    ("stmkHausstand", "Steiermark: Förderung zur Hausstandsgründung nach dem Erwerb der ersten gemeinsamen Wohnung beantragen", "Nur noch bei besonderem Härtefall",
     "§ 35 Stmk WFG", "LST40032910", "StmkWFG/Beguenstigte"),
    ("kuendigungsanfechtung", "Kündigung anfechten", "Anfechtung nicht mehr möglich",
     "§ 105 ArbVG", "NOR40245727", "ArbVG/Kuendigungsverfahren"),
    ("noeAnfechtung", "Als Vertragsbediensteter im Land Niederösterreich die Kündigung oder Entlassung bei Gericht anfechten", "Die Kündigung oder Entlassung gilt, auch wenn sie fehlerhaft war",
     "§ 61 LVBG + § 63", "LNO40078206 LNO40058432", "NOeLVBG/Beendigung"),
    ("ooeAnfechtung", "Als Vertragsbediensteter im Land Oberösterreich Ansprüche aus der Beendigung bei Gericht geltend machen (Unwirksamkeit einer Entlassung: 1 Monat nach Dienstende)", "Die Ansprüche sind ausgeschlossen",
     "§ 51 Oö. LVBG", "LOO40022570", "OoeLVBG/Beendigung"),
    ("sbgAnfechtung", "Als Vertragsbediensteter im Land Salzburg die Kündigung bei Gericht anfechten (bis 30. Juni 2027, mit Personalvertretung)", "Anfechtung nicht mehr möglich",
     "§ 66 L-VBG", "LSB40026057", "SbgLVBG/Beendigung"),
    ("buagTodesfall", "Tod eines Bauarbeiters: als Ehegatte, eingetragener Partner oder Kind das Geld von der Urlaubs- und Abfertigungskasse verlangen (schriftlich)", "Die Ansprüche fallen in die Verlassenschaft",
     "§ 3c BUAG", "NOR40232184", "BUAG/Todesfall"),
    ("buagAbgeltung", "Bauarbeit: Überbrückungsabgeltung beantragen, wenn Sie kein Überbrückungsgeld bezogen haben (es genügt der Antrag von Ihnen oder Ihrem Arbeitgeber; bei der Invaliditätspension müssen Sie selbst beantragen)", "Antrag nicht mehr möglich",
     "§ 13n BUAG", "NOR40232189", "BUAG/UeberbrueckungsAbgeltung"),
    ("buagWinterfeiertage", "Bauarbeit: Geld für die Winterfeiertage von der Kasse verlangen, wenn das Arbeitsverhältnis davor geendet hat", "Der Anspruch ist verfallen",
     "§ 13j BUAG", "NOR40153933", "BUAG/Winterfeiertage"),
    ("buagUeberbrueckung", "Bauarbeit: Überbrückungsgeld vor der Pension bei der Urlaubs- und Abfertigungskasse beantragen (mindestens so lange vorher)", "Der Antrag ist zu spät; welche Folge das hat, sagt das Gesetz nicht",
     "§ 13n BUAG", "NOR40232189", "BUAG/Ueberbrueckungsgeld"),
    ("urlaubVerjaehrt", "Urlaub verjährt", "Der Urlaub ist verjährt",
     "§ 4 UrlG", "NOR40137145", "UrlG/Verjaehrung"),
    ("kuendigungsentschaedigung", "Nach Entlassung oder Austritt Entschädigung einklagen", "Der Anspruch ist verloren",
     "§ 1162d ABGB", "NOR12018902", "ABGB/DienstvertragAufloesung"),
    ("teilzeitAnkuendigen", "Elternteilzeit ankündigen (Beginn mindestens drei Monate nach der Schutzfrist)",
     "Der gewünschte Beginn ist nicht gesichert", "§ 15j MSchG", "NOR40178140", "MSchG/Mutterschutz"),
    ("karenzAustritt", "Nach der Karenz wegen der Geburt vorzeitig austreten", "Das besondere Austrittsrecht ist weg",
     "§ 15r MSchG", "NOR40111599", "MSchG/KarenzErsatzAustritt15m"),
    ("karenzMelden", "Karenz als Mutter melden (Früh-, Mehrlings- oder Kaiserschnittgeburt: 12 Wochen)", "Karenz vielleicht nur noch mit Einverständnis des Arbeitgebers",
     "§ 15 MSchG", "NOR40255811", "MSchG/Meldungen"),
    ("karenzNachAblehnung", "Als Beamtin an einer Bundesstelle, Landes- oder Klassenlehrerin nach rechtskräftiger Ablehnung der Elternteilzeit Karenz melden (nur, solange das Kind im Karenzalter ist)", "Die Karenz statt der Teilzeit ist nicht gesichert",
     "§ 23 MSchG", "NOR40274675", "MSchG/OeffentlicherDienst23"),
    ("papamonat", "Papamonat beim Arbeitgeber ankündigen", "Der Anspruch ist nicht gesichert",
     "§ 1a VKG", "NOR40216903", "VKG/Meldungen"),
    ("abfertigungErklaerung", "Abfertigung neu: sagen, was mit dem Geld geschehen soll", "Das Geld bleibt veranlagt; bei Pension zahlt die Kasse selbst aus",
     "§ 17 BMSVG", "NOR40168637", "BMSVG/Abfertigung"),
    ("bvKasseBeitritt", "Als Arbeitgeber den Vertrag mit einer Vorsorgekasse abschließen", "Die Kasse wird zugewiesen",
     "§ 10 BMSVG", "NOR40094091", "BMSVG/KassenAuswahl9"),
    ("bvKasseAufforderung", "Als Arbeitgeber nach dem Schreiben der Krankenkasse den Vertrag mit einer Vorsorgekasse abschließen", "Die Kasse wird zugewiesen",
     "§ 27a BMSVG", "NOR40210214", "BMSVG/KassenZuweisung27a"),
    ("sicherheitsvertrauensperson", "Als Arbeitgeber eine neue Sicherheitsvertrauensperson bestellen, wenn die Zeit der bisherigen abläuft, sie vorher ausscheidet oder mehr als acht Wochen verhindert ist (außerhalb der Saison in Saisonbetrieben: 3 Monate)", "Strafe möglich, wenn mehr als 50 Leute beschäftigt sind",
     "§ 7 SVP-VO + § 6 + § 3", "NOR12111409 NOR12111408 NOR12111405", "ASchG/Mitsprache"),
    ("arbeitsunfallMelden", "Als Arbeitgeber einen Arbeitsunfall der Unfallversicherung melden (bei Tod oder mehr als drei Tagen Arbeitsunfähigkeit)", "Die Pflicht zur Meldung ist verletzt",
     "§ 363 ASVG", "NOR40264362", "ASchG/Arbeitnehmerpflichten"),
    ("ersthelferAuffrischung", "Als Arbeitgeber Ersthelfer zur Auffrischung schicken (acht Stunden; geteilt alle zwei Jahre vier Stunden)", "Der Betrieb hat vielleicht nicht mehr genug Ersthelfer",
     "§ 40 AStV", "NOR40109329", "ASchG/Arbeitsraeume"),
    ("arbeitsmittelPruefen", "Als Arbeitgeber Kran, Hebebühne, Ladebordwand, elektrisches Tor oder Stapler (ohne Prüfpflicht nach dem Kraftfahrgesetz) prüfen lassen (auf jeden Fall einmal in jedem Kalenderjahr; nach Umsturz, Überlastung oder größerer Reparatur vor der nächsten Benutzung)", "Ohne Prüfung darf niemand damit arbeiten; Strafe möglich",
     "§ 8 AM-VO", "NOR40116546", "ASchG/ArbeitsmittelPruefung"),
    ("elektrogeraetePruefen", "Als Arbeitgeber bewegliche Elektrogeräte mit Schutzleiter in der Arbeitsstätte prüfen lassen (außer sie hängen nur an besonders geschützten Steckdosen; bei Explosionsgefahr alle 3 Jahre oder jedes Jahr)", "Die Prüfpflicht ist verletzt",
     "§ 9 ESV 2012", "NOR40136098", "ASchG/ArbeitsmittelPruefung"),
    ("grenzwertKontrollmessung", "Als Arbeitgeber die Luft am Arbeitsplatz wieder messen lassen, wenn das letzte Ergebnis zwischen halbem und ganzem Grenzwert lag und die Luft nicht ohnehin laufend zu überwachen ist (auf jeden Fall einmal in jedem Kalenderjahr)", "Die Pflicht zur Kontrolle ist verletzt",
     "§ 29 GKV", "NOR40135105", "ASchG/Grenzwerte"),
    ("augenuntersuchungAnbieten", "Als Arbeitgeber Beschäftigten wieder eine Augenuntersuchung anbieten, wenn sie im Schnitt mehr als zwei Stunden am Stück oder mehr als drei Stunden am Tag am Bildschirm arbeiten (bei Beschwerden durch die Bildschirmarbeit schon früher)", "Die Pflicht zum Anbieten ist verletzt",
     "§ 11 BS-V", "NOR12115562", "ASchG/Bildschirmarbeit"),
    ("schutzausruestungUnterweisen", "Als Arbeitgeber Beschäftigte wieder in der Schutzausrüstung unterweisen (bei regelmäßiger Verwendung kann der Betrieb bis zu drei Jahre festlegen, außer für Bergung und Rettung bei Ausrüstung gegen Absturz, Ertrinken oder Versinken)", "Die Pflicht zur Unterweisung ist verletzt",
     "§ 7 PSA-V", "NOR40161920", "ASchG/Schutzausruestung"),
    ("pflichtuntersuchungWiederholen", "Als Arbeitgeber Beschäftigte wieder zur Pflichtuntersuchung schicken, etwa bei Arbeit mit Blei, Benzol oder Chrom VI (2 Jahre bei Schweißrauch, Quarz, Asbest, schwerem Atemschutz oder großer Hitze; 4 Wochen oder 3 Monate bei manchen Arbeiten mit Blei, Quecksilber oder Benzol; früher, wenn der Arzt oder das Arbeitsinspektorat es vorsieht; 10 % Überschreitung sind erlaubt, höchstens 30 Tage)", "Die Person darf damit nicht mehr arbeiten",
     "§ 49 ASchG + Anlage 1 VGÜ", "NOR12108946 NOR40274799", "ASchG/Gesundheitsuntersuchungen"),
    ("hoertestWiederholen", "Als Arbeitgeber Beschäftigte wieder zum Hörtest schicken, wenn der Lärm im Tagesschnitt über 85 Dezibel oder in Spitzen über 137 Dezibel liegt (auch wenn sie Gehörschutz tragen; höchstens 30 Tage Überschreitung sind erlaubt)", "Die Pflicht zum Hörtest ist verletzt",
     "§ 50 ASchG + Anlage 1 VGÜ", "NOR12108947 NOR40274799", "ASchG/Gesundheitsuntersuchungen"),
    ("absturzUebung", "Als Arbeitgeber wieder üben lassen, wie man Ausrüstung gegen Absturz, Ertrinken oder Versinken anlegt und wie man jemanden rettet (bei regelmäßiger Verwendung kann der Betrieb bis zu drei Jahre festlegen)", "Die Pflicht zur Übung ist verletzt",
     "§ 14 PSA-V", "NOR40161927", "ASchG/Schutzausruestung"),
    ("absturzAusruestungPruefen", "Als Arbeitgeber Gurte, Seile und andere Ausrüstung gegen Absturz von einer fachkundigen Person prüfen lassen (bei Bedarf früher)", "Ohne Prüfung darf niemand die Ausrüstung verwenden",
     "§ 14 PSA-V", "NOR40161927", "ASchG/Schutzausruestung"),
    ("begehungArbeitsstaette", "Als Arbeitgeber mit 11 bis 50 Beschäftigten in der Arbeitsstätte wieder eine Begehung durch Sicherheitsfachkraft und Arbeitsmediziner machen lassen (genau: einmal in jedem Kalenderjahr; bis 10 Beschäftigte einmal in zwei, nur mit Büroplätzen einmal in drei Kalenderjahren)", "Die Pflicht zur Begehung ist verletzt",
     "§ 77a ASchG", "NOR40245746", "ASchG/Praeventivdienste"),
    ("unternehmermodellWeiterbildung", "Als Arbeitgeber, der mit einem Kurs selbst die Aufgaben der Sicherheitsfachkraft übernimmt, eine Weiterbildung mit mindestens 14 Einheiten machen", "Der Betrieb braucht wieder eine Sicherheitsfachkraft oder das Präventionszentrum",
     "§ 78b ASchG", "NOR12116698", "ASchG/Betreuungswahl"),
    ("stellungnahmePraeventivfachkraft", "Als Arbeitgeber dem Arbeitsinspektorat antworten, wenn es beanstandet, dass Sicherheitsfachkraft oder Arbeitsmediziner ihre Aufgaben nicht erfüllen (mit Arbeitsschutzausschuss stattdessen diesen sofort einberufen)", "Die Pflicht zur Stellungnahme ist verletzt",
     "§ 87 ASchG", "NOR12108984", "ASchG/Praeventivpflichten"),
    ("arbeitsstaetteEroeffnen", "Eine nach dem Arbeitnehmerschutz bewilligte Arbeitsstätte in Betrieb nehmen, etwa eine Krankenanstalt (die Behörde kann auf Antrag auf 7 Jahre verlängern)", "Die Bewilligung erlischt",
     "§ 92 ASchG", "NOR12113635", "ASchG/Arbeitsstaettenbewilligung"),
    ("arbeitsstaetteWiederEroeffnen", "Eine nach dem Arbeitnehmerschutz bewilligte Arbeitsstätte nach einer Unterbrechung wieder in Betrieb nehmen, etwa eine Krankenanstalt (ob eine Verlängerung auf 7 Jahre auch hier möglich ist, ist nicht sicher)", "Die Bewilligung erlischt",
     "§ 92 ASchG", "NOR12113635", "ASchG/Arbeitsstaettenbewilligung"),
    ("abfertigungTod", "Als Ehegatte, eingetragener Partner oder Kind mit Familienbeihilfe die Abfertigung oder das Geld aus der Selbständigenvorsorge verlangen (schriftlich)", "Meldet sich niemand, fällt es in die Verlassenschaft; sonst nur noch Forderung gegen die, die bekommen haben",
     "§ 14 BMSVG + § 55", "NOR40270655 NOR40227697", "BMSVG/AuszahlungFaellig15"),
    ("selbstKasseWaehlen", "Als Selbständiger mit GSVG-Krankenversicherung ohne Vorsorgekasse für Mitarbeiter eine Vorsorgekasse wählen", "Die Kasse wird zugewiesen",
     "§ 53 BMSVG", "NOR40263094", "BMSVG/Selbstaendigenvorsorge49"),
    ("selbstBeitragWeiter", "Trotz Eigenpension weiter in die Selbständigenvorsorge einzahlen: schriftlich erklären", "Die Beiträge enden mit dem Tag vor der Pension",
     "§ 52 BMSVG", "NOR40210216", "BMSVG/Selbstaendigenvorsorge49"),
    ("selbstFreiwillig", "Als Freiberufler oder Bauer freiwillig in die Selbständigenvorsorge eintreten", "Danach kann man sich nicht mehr verpflichten",
     "§ 64 BMSVG", "NOR40210220", "BMSVG/Selbstaendigenvorsorge49"),
    ("selbstErklaerung", "Selbständigenvorsorge: nach Ruhen oder Ende der Tätigkeit sagen, was mit dem Geld geschehen soll", "Das Geld bleibt veranlagt",
     "§ 58 BMSVG", "NOR40094139", "BMSVG/SelbstaendigenAuszahlung55"),
    ("pflichtteil", "Pflichtteil einklagen", "Der Anspruch ist verjährt",
     "§ 1487a ABGB", "NOR40173068", "ABGB/VerjaehrungKurzeFristen"),
    ("scheidungVerschulden", "Scheidung wegen Verschuldens", "Dieser Scheidungsgrund zählt nicht mehr",
     "§ 57 EheG", "NOR40013413", "EheG/Scheidung"),
    ("anfechtungIrrtum", "Vertrag wegen Irrtums anfechten", "Das Recht ist verjährt",
     "§ 1487 ABGB", "NOR40173066", "ABGB/VerjaehrungKlage"),
    ("rekursAusserstreit", "Rekurs in Familien-, Erb- und anderen Außerstreitsachen (Regelfall)", "Der Rekurs ist verspätet",
     "§ 46 AußStrG", "NOR40124991", "AussStrG/Rekurs"),
    ("aufteilung", "Nach der Scheidung Vermögen und Ersparnisse aufteilen (Vereinbarung oder Antrag bei Gericht)", "Der Anspruch ist weg",
     "§ 95 EheG", "NOR12024836", "EheG/Aufteilung"),
    ("kjhtMassnahme", "Als Elternteil oder Kind eine sofort getroffene Maßnahme der Jugendhilfe (etwa eine Unterbringung) bei Gericht prüfen lassen", "Der Antrag ist verspätet",
     "§ 107a AußStrG", "NOR40192599", "AussStrG/VorlaeufigeMassnahmenKjht"),
    ("kjhtMassnahmeBeendet", "Nach dem Ende einer solchen Maßnahme bei Gericht feststellen lassen, dass sie unzulässig war", "Der Antrag ist verspätet",
     "§ 107a AußStrG", "NOR40192599", "AussStrG/VorlaeufigeMassnahmenKjht"),
    ("betretungsverbot", "Nach einem Betretungsverbot länger geschützt bleiben: einstweilige Verfügung so früh beantragen, dass das Gericht die Polizei noch rechtzeitig verständigt", "Das Verbot endet",
     "§ 38a SPG", "NOR40235793", "SPG/Betretungsverbot"),
    ("beihilfeRueckwirkend", "Familienbeihilfe rückwirkend beantragen: So weit zurück zahlt das Finanzamt", "Ältere Monate sind verloren",
     "§ 10 FLAG", "NOR40169865", "FLAG/Familienbeihilfe"),
    ("beihilfeMelden", "Dem Finanzamt melden, wenn die Familienbeihilfe wegfallen kann oder sich Name oder Anschrift ändert",
     "Zu viel Bezahltes zurückzahlen; bei Vorsatz oder grober Fahrlässigkeit auch eine Strafe", "§ 25 FLAG", "NOR40217811", "FLAG/Rueckforderung"),
    ("bbpgVersorgungAntrag", "Als Kind oder früherer Ehegatte eines verstorbenen ÖBB-Beamten die Versorgung beantragen",
     "Die Versorgung gibt es erst ab dem Antrag, nicht ab dem Tod", "§ 16 BB-PG + § 18", "NOR40235236 NOR40160121",
     "BBPG/Waisen BBPG/Hinterbliebene"),
    ("bbpgErhoehungAntrag", "Als Witwe oder Witwer eines ÖBB-Beamten die Erhöhung beantragen, wenn die Voraussetzungen erst später erfüllt sind",
     "Die Erhöhung gibt es erst ab dem Monat des Antrags", "§ 14b BB-PG", "NOR40104575", "BBPG/Witwen"),
    ("schadenersatz", "Schadenersatz", "Der Anspruch ist verjährt",
     "§ 1489 ABGB", "NOR12019236", "ABGB/VerjaehrungSchadenersatz"),
    ("vbgBauschaden", "Entschädigung verlangen, wenn Ihr Grundstück in Vorarlberg nach einem Straßenbau nicht mehr zweckmäßig zu bewirtschaften ist; ohne Einigung danach die Festsetzung beantragen", "Der Anspruch ist verloren",
     "§ 38 Straßengesetz", "LVB40009719", "VbgStrG/Pflichten"),
    ("sbgVorarbeitenSchaden", "Salzburg: Ersatz für Schäden durch Vorarbeiten zu einer Straße bei der Bezirksverwaltungsbehörde verlangen", "Vor der Bezirksverwaltungsbehörde kann der Ersatz nicht mehr verlangt werden",
     "§ 16 Sbg. Landesstraßengesetz", "LSB12002278", "SbgStrG/Enteignung"),
    ("sbgVorarbeitenGericht", "Salzburg: die Höhe der Entschädigung für solche Schäden beim Gericht überprüfen lassen", "Die Höhe aus dem Bescheid kann nicht mehr beim Gericht bekämpft werden",
     "§ 16 Sbg. Landesstraßengesetz", "LSB12002278", "SbgStrG/Enteignung"),
    ("noeWiederherstellung", "Niederösterreich: wenn Ihr Recht (etwa Wege- oder Nutzungsrecht) durch eine Enteignung erloschen ist und das Grundstück zurückübereignet werden soll: Wiederherstellung beantragen", "Das Recht wird im Rückübereignungsbescheid nicht mehr zuerkannt",
     "§ 11a NÖ Straßengesetz", "LNO40007538", "NOeStrG/Wiederherstellung"),
    ("tirRueckuebereignung", "Tirol: für eine Straße enteignetes Grundstück zurückverlangen, wenn das Vorhaben nicht oder nur kleiner ausgeführt wird", "Der Antrag auf Rückübereignung ist nicht mehr möglich",
     "§ 73 Tir. Straßengesetz", "LTI40036982", "TirStrG/Enteignung"),
    ("rechnungen", "Rechnungen für Waren und Leistungen eines Betriebs", "Der Anspruch ist verjährt",
     "§ 1486 ABGB", "NOR40108842", "ABGB/VerjaehrungKlage"),
    ("allgemeineVerjaehrung", "Andere Forderungen, wenn Gesetz oder Vertrag nichts Kürzeres bestimmt", "Das Recht ist verjährt",
     "§ 1478 ABGB", "NOR12019224", "ABGB/VerjaehrungKlage"),
    ("jahresabschlussAufstellen", "Jahresabschluss aufstellen und dem Aufsichtsrat vorlegen (falls es einen gibt)", "Zwangsstrafen gegen Geschäftsführung und Gesellschaft",
     "§ 222 UGB + § 284", "NOR40275560 NOR40276908", "UGB/JahresabschlussGliederung"),
    ("jahresabschlussVersammlung", "Jahresversammlung: über Gewinn und Entlastung beschließen, bei der GmbH auch den Abschluss feststellen",
     "AG: Zwangsstrafen gegen den Vorstand. GmbH: Spätere Beschlüsse gelten trotzdem; die Geschäftsführung kann haften", "§ 35 GmbHG + § 104 AktG + § 258",
     "NOR12038609 NOR40275540 NOR40216760", "GmbHG/Generalversammlung34"),
    ("jahresabschlussEinreichen", "Abschluss beim Firmenbuch einreichen", "Zwangsstrafen gegen Geschäftsführung und Gesellschaft, immer wieder",
     "§ 277 UGB + § 283", "NOR40275593 NOR40275584", "UGB/OffenlegungJahresabschluss"),
]
RIS = "https://www.ris.bka.gv.at/Dokumente/Bundesnormen/"


def ris(text: str, nor: str) -> str:
    return f"[{text}]({RIS}{nor}/{nor}.html)"


# Die Tabelle „In der COVID-Zeit galt länger“: Kopf und jede Zeile zeichengenau (auch die volle RIS-Adresse).
COVID_KOPF = "| Bilanzstichtag | aufstellen bis | einreichen bis | Bestimmung |"
MODELL = "[Modell](AustrianLawLean/UGB/JahresabschlussPandemie.lean)"


def wert(name: str) -> int:
    """Die Dauern der COVID-Tabelle stehen als benannte Werte im Modul, gebunden in `jahresabschluss_covid_dauer`."""
    return int(re.search(rf"^def {name} : Nat := (\d+)$", MODUL, re.M).group(1))


def monate_von(zeile: str) -> int:
    return int(re.search(rf"\| \.{zeile} => \.monate (\d+)", MODUL).group(1))


OFFEN_M, AUF_M, HEMM_T = wert("covidOffenlegungMonate"), wert("covidAufstellungMonate"), wert("covidHemmungTage")
UEBLICH_AUF, UEBLICH_EIN = monate_von("jahresabschlussAufstellen"), monate_von("jahresabschlussEinreichen")
SOLL_COVID = [
    f"| 22. Juni 2019 bis 13. Oktober 2019 | wie üblich, {UEBLICH_AUF} Monate | {UEBLICH_EIN} Monate und {HEMM_T} Tage | {ris('§ 2 1. COVID-19-JuBG', 'NOR40221458')} · {MODELL} |",
    f"| 14. Oktober 2019 bis 30. Juni 2022 | {AUF_M} Monate, wenn es wegen der Pandemie nicht früher ging | {OFFEN_M} Monate | {ris('§ 3a COVID-19-GesG', 'NOR40222715')}, {ris('§ 4', 'NOR40249085')} · {MODELL} |",
    f"| 1. Juli 2022 bis 30. Oktober 2022 | 31. März 2023, wenn es wegen der Pandemie nicht früher ging | 30. Juni 2023 | {ris('§ 4 COVID-19-GesG', 'NOR40249085')} · {MODELL} |",
]
JAHR_KOPF = "| Geschäftsjahr bis 31. Dezember | aufstellen bis | wegen der Pandemie spätestens | einreichen bis |"
KOPF = "| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |"
# Die Tabelle zur Steuererklärung: Kopf und jede Zeile zeichengenau; ihre Daten stehen als `tagNr` im Modul `BAO/Erklaerung133.lean`.
ERKLAERUNG_KOPF = '| Steuererklärung | Bis wann | Beispiel | Freie Tage | Versäumt? | Paragraph und Modell |'
MODELL_ERKLAERUNG = '[Modell](AustrianLawLean/BAO/Erklaerung133.lean)'
SOLL_ERKLAERUNG = [
    '| Einkommen-, Körperschaft-, Umsatzsteuer, Feststellung | bis Ende Juni über FinanzOnline; Papier nur bei Unzumutbarkeit, dann Ende April, jeweils im Folgejahr | für 2026: Mittwoch, 30. Juni 2027 (Papier: Freitag, 30. April 2027) | nächster Werktag | Verspätungszuschlag bis 10 % möglich, unter 50 Euro keiner | [§ 134 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40263545/NOR40263545.html), [§ 135](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40043933/NOR40043933.html) · [Modell](AustrianLawLean/BAO/Erklaerung133.lean) |',
    '| Dasselbe mit Steuerberatung in der Quote | 31. März des zweitfolgenden Jahres, bei Verlängerung 30. Juni; betriebliche Feststellung früher | für 2025: Mittwoch, 31. März 2027 | nächster Werktag | Abberufung | [§ 134a BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40258397/NOR40258397.html), [Quotenregelungsverordnung](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40262391/NOR40262391.html) · [Modell](AustrianLawLean/BAO/Erklaerung133.lean) |',
    '| Umsatzsteuer-Voranmeldung samt Zahlung (wenn Sie eine abgeben müssen) | bis zum 15. des zweitfolgenden Monats | für Jänner 2027: Montag, 15. März 2027 | nächster Werktag, auch nach dem 24.12. | Säumniszuschlag | [§ 21 UStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40265464/NOR40265464.html), [§ 210 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40013957/NOR40013957.html) · [Modell](AustrianLawLean/UStG/Veranlagung.lean) |',
]
# Absätze nach der COVID-Tabelle, deren Daten in einem Satz des Moduls stehen müssen.
DATEN_SAETZE = {"* **Jahresversammlung:**": ("jahresabschluss_covid_versammlung", set()),
                "* **1. bis 30. Oktober 2022:**": ("jahresabschluss_covid_tabelle", set())}
# Zahlen, Einheiten und Monatsnamen aller Texte außerhalb der Tabellen, und die Dokumentnummern ihrer Links, je in der Reihenfolge der Seite.
ZAHLEN = "ein ein ein eine Tagen ein keine 27 Dezember 2026 Tage Werktag einem Werktag 24 Dezember Tage eine ein höchstens ein zwei Wochen 71 33 drei Monate 308 49 50 ein Tage Tag keine 31 März 1 März zwei Jahren 75 57 15 Jänner 31 Jänner 63 59 79 einer 31 Jänner einen zwei Wochen 10 15 nicht nicht Tag Tag einer fünf Tage einem nicht nicht nicht nicht zwei Wochen vier einem Werktag 24 Dezember nicht nicht 73 vier Wochen zwei Wochen nicht einer Woche nicht 9 nicht drei Werktage 73 70 69 vier Monaten 75 2027 6 7 September 13 14 September 10 nicht 23 Juni nicht einen 10 einer spätestens Tagen eine einem frühestens zwei Wochen spätestens vier Wochen Tage 2027 5 Oktober 12 Oktober einem 23 einer spätestens vier Wochen 22 September 2027 25 August Tag 74 40 nicht 2027 17 September 24 September 42 keine ein 18 nicht spätestens Tag ein Werktag nicht 20 einen vier Wochen drei Monaten sechs Monaten drei einen 67 367 2026 16 Oktober 2023 28 April 2028 eine einem 28 April 2026 nicht 21 28 April 2027 58 19 Jänner 2013 19 Jänner 2033 einen 41 drei Tagen kein drei Tagen zwei Tagen nicht 39 spätestens Tag 43 einer höchstens eine Woche Tag 51 einen 102 einen einer Woche 40 1 November 15 April 102 zwei ein Jahr 79 30 Juli 2026 30 Mai 2027 30 Juli 2027 132 38 eine ein ein zwei Jahren zwei Jahren ein drei Jahre keine 30 drei Jahre 1 Juli 2017 zwei ein Jahr 4 4 vier Monate nicht einer nicht 24 eine Woche Woche 57 60 Woche zwei Wochen 93 108 5 nicht frühestens nicht 42 2024 10 Dezember 2026 zwei Wochen 24 Dezember 28 Dezember 2026 29 Dezember nicht 14 Tagen 461 2 15 Juli 17 August 24 Dezember 6 Jänner 222 39 4 23 ein eine einen 27 nicht vier Wochen 14 Tage 521 eine ein nicht 54 keine einer 26 November 2026 24 Dezember 6 Jänner 7 Jänner 2027 eine eine ein eine 14 Tage 11 kein einem 18 50 Euro 1 höchstens zwölf Monate 12 nicht ein 3 nicht spätestens einen Monat nicht 3 keine 14 Tage ein zwei Werktagen 13 zwei Jahre ein Jahr ein Jahr 10 4 933 4 nicht 9 12 März 2027 14 Tage 26 März 30 März nicht 26 März einer 31 Mai 2027 zwei Monate frühestens sechs Monaten sechs Monate nicht 16 6 sechs Monaten 17 8 18 2 19 2 5 März 2027 5 März 2030 Tag nicht 33 1 Tag spätestens einen Monat 30 frühestens sechs Monate einem Jahr drei Monaten 29 einer nicht höchstens 6 Monate nicht 53 31 Jänner 2027 spätestens 31 Dezember 2026 Monate drei Jahren zwei Wochen einer 107 nicht zwei Wochen einem nicht 106 sechs Monate fünf Jahren ein sechs Monaten 17 34 Tag nicht nicht Tagen eine drei Monate nicht eine einer Woche einer drei Monaten zwei Monate spätestens fünf 10 2 4 höchstens ein Monat 19 20 1159 mindestens zwei Wochen Woche 19 nicht nicht sechs Monaten vier Wochen 26 Wochen vier Wochen 13 Wochen 19 nicht Monat nicht nicht eine nicht 26 drei Monaten einem Jahr nicht 44 8 124 Monat einem Tag 64 31 Dezember 2024 31 Dezember 2026 nicht 1 Jänner 2027 drei Jahre frühestens ein Jahr dreißig Jahre einem spätestens vier Wochen 2027 4 Juni 11 Juni fünf Tagen acht 31 einer 31 Dezember 29 einer eine 30 November einem 30 einer eine Woche fünf 30 nicht einer Woche nicht 1 September 2027 eine 45 33 ein zwei Wochen vier Wochen nicht höchstens vier Wochen ein zwei Wochen mindestens vier Tage vier vier nicht 44 57 7 einen einer Woche mindestens zwei Wochen 63 sechs Monate nicht zehn Jahre drei Jahre nicht nicht nicht eine mindestens vier Wochen 157 spätestens drei Wochen 8 Jänner 2027 22 Jänner 15 Jänner Tag einem 12 spätestens vier Wochen einer 8 März 2027 8 Februar 13 2025 26 30 Juni 2027 2026 1 Jänner 31 Dezember 2027 30 30 eine einen vier Wochen 11 Jänner 2027 8 Februar sechs Monaten nicht zwei Wochen eine 43 44 2027 1 März 2027 28 Februar 30 September 58 4 Tag zwölf Monate eine eine eine keine spätestens zwölf Monaten einer zwei Wochen 28 April 2026 nicht 43 vier Monaten drei Monate nicht 29 40 mindestens sechs Monate 29 38 einen Monat 1 März 2027 1 April 50 12 März 2026 drei Jahre 12 März 2027 12 März 2030 drei Jahren 1486 mindestens drei drei Monate einer 54 5 spätestens 10 Jahren 6 10 Jahre 13 eine nicht 3 Dezember 2026 3 Dezember 2029 4 Dezember 2029 nicht einen 31 Dezember Tag einen nicht nicht 278 279 fünf Monate acht Monaten 27 ein neun Monaten 22 Monate 21 22 fünf Monate nicht 18 31 Dezember 2026 31 Mai 2027 31 August 2027 30 September 2027 Tag 31 Dezember nicht einem Tag 31 Oktober 2022 22 Juli 2019 30 Juni 2022 zwölf Monate 31 Oktober 2022 nicht 2 19 1 30 Oktober 2022 30 Juni 2023 neun Monate neun Monate nicht Tage Tag nicht Wochen eine Monaten Monats nicht 33 eine nicht einer Tag 169 einer ein Tag nicht 17 24 Dezember eine 33 2 108 3 nicht eine nicht Tage nicht Tagen"
BELEGE = "NOR40254634 NOR40235311 NOR40145137 NOR40280810 NOR40280811 NOR40273733 NOR40273733 NOR40264633 NOR40212116 NOR40196984 NOR40281990 NOR40244999 NOR40245009 NOR40281999 NOR40212048 NOR40247612 NOR40150743 NOR40190825 NOR40271965 NOR40185002 NOR40277418 NOR40277026 NOR40089384 NOR40279609 NOR40277023 NOR40279609 NOR40279592 NOR40279604 NOR40277414 NOR40277333 NOR40277399 NOR40277349 NOR40124567 NOR40124564 NOR40124905 NOR40124990 NOR40106053 NOR40105052 NOR40234037 NOR40162337 NOR40245435 NOR40279239 NOR40162338 NOR40204682 NOR40204683 NOR40176283 NOR40279639 NOR40237220 NOR40237226 NOR40105103 NOR40162138 NOR40273695 NOR40123098 NOR12097081 NOR40168637 NOR12092403 NOR40178133 NOR12097392 NOR12092388 NOR40198599 NOR40273789 NOR12113709 NOR40243247 NOR40206209 NOR40212095 NOR40245005 NOR40230637 NOR40245011 NOR40247615 NOR40273727 NOR40280800 NOR40235305 NOR40212112 NOR40204947 NOR40130084 NOR40275505 NOR40217813 NOR40217817 NOR40232425 NOR40232442 NOR40232444 NOR40246755 NOR40271925 LNO40014742 LNO40014742 LNO40046261 NOR40108842 NOR12015045 NOR40153328 NOR12036592 NOR40214165 NOR40167724 NOR12160322 NOR40275603 NOR40029832 NOR40167773 NOR12037024 NOR40249084 NOR40254631 NOR12112274 NOR40096031"
ZAHLWORT = (r"\d+|\b(?:ein(?:e[rmn]?)?|zwei|drei|vier|fünf|sechs|sieben|acht|neun|zehn|elf|zwölf|vierzehn|dreißig)\b"
            r"|\b(?:Tag(?:e|en)?|Werktag(?:e|en)?|Woche(?:n)?|Monat(?:e|en|s)?|Jahr(?:e|en|s)?|Euro|Uhr|Jänner|Februar|März|April|Mai|Juni"
            r"|Juli|August|September|Oktober|November|Dezember|frühestens|spätestens|höchstens|mindestens|nicht|kein(?:e)?)\b")
MONATE = "Jänner Februar März April Mai Juni Juli August September Oktober November Dezember".split()
BEREICH = {"behoerde": "Behörde und Steuer", "gericht": "Gericht", "kauf": "Kauf und Vertrag", "versicherung": "Versicherung", "wohnen": "Wohnen",
           "arbeit": "Arbeit", "familieErbe": "Familie und Erbe", "schaden": "Schaden und Verjährung", "firma": "Firma: Jahresabschluss"}
# Daten im Beispieltext, die nicht als Literal im Satz stehen: rechnerisches Ende und Grenzen der Hemmung.
SOLL_SUMMEN = "7f98368aef 5e0332b33d 73dbc771d8 6324f89e25 43f6406b4c b70d19fb79 4d2dfedc52 3eb21dae51 31a87a660a 972234988d 2f6e5dcdd2 bc1ecb9290 f8134dea75 7176923382 f3d5391184 19328d398c b3bf748746 f3d1ec9cf9 7c6e44fc2d c9493593d4 dd8428e58b a539bbfb11 c3f7037764 2abe8433c7 ef9e08beac 093d6b5e3f 598b7e9b09 51bb884623 afc9c75ddb c7fa2fabef 76b3f6171c 1b642bff64 a7d7f885ac 0f251de190 5b084fc311 639c2d40f0 bd9bdc5ca2 3f8afbcfa7 f0f000011b a3fe98cdf3 24f64568aa dfb5ec875b 8d767eb10a d9e53a91d2 0259952f7d d9d07e3c79 0914af9010 ffb9077953 c89f099428 22cd377d11 4c71e6b6aa 468afd6d96 ee445b2b6d 836bb6bbd6 ceca38bcfe 40b7c43d8c ed05ebd342 6443153e66 4ea48b9485 58c1b7ba23 e67376f726 a01901dcf1 6f251f4620 5965d689b1 74f2231e7f 5a60476a27 2b3931a799 5ac9ea2612 7f98368aef 6cb44e4181 af9156807a 23f41e85fe 108687b4a2 b457d2018e 230b8c49e7 3f64b586ab df63ab9639 05c5e1ee85 2d70477df9 7f98368aef edeeb1db8f b3c81d6c58 13f1c423f5 964008dcbd 8100915d44 7c4b6499b6 182c0261e0 7f98368aef 603c9a7cee 7fa43e9638 e0506fedd7 1e0c72f7e7 f0d5813ced 1b4c7073ed d2a6d3ce79 a1310e5afc 184ecd0829 7f98368aef 7cec280e26 796257c33c ae9d8a4a0a e0ae945207 58e7132983 e5f4f820bc 3e1c718da1 eb0b010a69 bcb9ad7d73 7c654052dd b91077686f 7f98368aef 05a19cff13 9f4d8a2442 0e728a7cd1 de65fd5266 ece4e3b08a aec03468b6 2ecde1c35c c541eb11c5 2514cc5a51 502ac4d923 12029fbb3a 130f969a5a 3b8419316d 0f581ad972 cb8157cc6e 3c92952b28 9c8b378a8c 948abcbbbb a6ff12a5a8 73b56614fd 501d0b810d 0c98e202e2 b0a8990102 b752c403f3 cb5ef77b8d 54f16b8f55 a5a0c5e96d c53dc9f4a5 232a01b131 289568cbed 8cd59e6232 fabc13000b 67763c7b1c e7814db655 e0a47f8422 aaa873b9f6 07670fd804 b5b6e8505a 78ff2cacd8 52786e40bf 7f98368aef 8681d2e1d2 5d36afffe2 7b4b252f85 d4219c36ac 5ae9ed5752 b52b3ea372 2cfc872d5c 7346d7747f 0c72eab451 ff8d13ea84 1cd95c68ca a769744820 7f98368aef 84a3c51d60 d719d51502 5c2880835c 7096a3f154 4c62461f6f 69d0cd1707 f321942b8d e6fd16942d 7f98368aef fcba77d778 d899fdf240 e9e4e3b35d b341d50ce0 f0cf6f237a c9adeb5d12 fe04c572c0 3b6123f5f2 7d01b0e718 e9bf925829 e99d82dfdb 1b1b9675f0"
SOLL_REST = "aa91ca254d"
# Die Fehlerseite zu § 4 Abs 3 COVID-19-GesG, als Ganzes.
SOLL_FEHLERSEITE = "ccada39ab1"
ZUSAETZLICH = {"behoerde": {(2026, 12, 24), (None, 12, 24)}, "gericht": {(None, 12, 24), (None, 1, 6)}, "kauf": {(None, 3, 26)},
               "familieErbe": {(2026, 3, 12)}}

fehler: list[str] = []


def abschnitt(anfang: str, ende: str) -> str:
    return MODUL[MODUL.index(anfang):MODUL.index(ende, MODUL.index(anfang))]


def zuordnung(anfang: str, ende: str, wert: str) -> dict[str, str]:
    """`def f : Zeile → …` mit Zeilen `| .a | .b => wert` (auch über zwei Zeilen)."""
    ergebnis: dict[str, str] = {}
    text = abschnitt(anfang, ende)
    for namen, w in re.findall(r"((?:\|\s*\.\w+\s*)+)=>\s*" + wert, text):
        for n in re.findall(r"\.(\w+)", namen):
            ergebnis[n] = w
    return ergebnis


def frist(art: str, n: str) -> str:
    return f"{n} {EINHEIT[art][0] if n == '1' else EINHEIT[art][1]}"


zeilen = re.findall(r"^  \| (\w+)$", abschnitt("inductive Zeile", "deriving"), re.M)
dauer = {n: w.split() for n, w in zuordnung("def dauer ", "/-- Eine zweite", r"\.(\w+ \d+)").items()}
zusatz_art = {}
for namen, art, d in re.findall(r"((?:\|\s*\.\w+\s*)+)=>\s*\.(danach|hoechstens)\s+\(\.(\w+ \d+)\)",
                                abschnitt("def zusatz ", "/-- Womit")):
    for n in re.findall(r"\.(\w+)", namen):
        zusatz_art[n] = (art, d.split())
beginn = zuordnung("def beginn ", "/-- Was mit dem Ende", r"\.(\w+)")
frei = zuordnung("def frei : Zeile", "/-! ## Die Fristen", r"\.(\w+)")

alle_zeilen = SEITE.splitlines()
covid_ab = alle_zeilen.index(COVID_KOPF) if COVID_KOPF in alle_zeilen else None
covid_zeilen = []
if covid_ab is None:
    fehler.append("Kopfzeile der COVID-Tabelle fehlt oder geändert")
    covid_bis = 0
else:
    covid_bis = covid_ab + 2
    while covid_bis < len(alle_zeilen) and alle_zeilen[covid_bis].startswith("|"):
        covid_zeilen.append(alle_zeilen[covid_bis])
        covid_bis += 1
if covid_zeilen != SOLL_COVID:
    fehler.append("COVID-Tabelle geändert: " + " / ".join(z for z in covid_zeilen if z not in SOLL_COVID or True)[:600])
haupt = alle_zeilen if covid_ab is None else alle_zeilen[:covid_ab] + alle_zeilen[covid_bis:]
if ERKLAERUNG_KOPF not in haupt:
    fehler.append("Kopfzeile der Tabelle zur Steuererklärung fehlt oder geändert")
else:
    ab = haupt.index(ERKLAERUNG_KOPF)
    bis = ab + 2
    while bis < len(haupt) and haupt[bis].startswith("|"):
        bis += 1
    if haupt[ab + 2:bis] != SOLL_ERKLAERUNG:
        fehler.append("Tabelle zur Steuererklärung geändert")
    haupt = haupt[:ab] + haupt[bis:]


def datum(t: tuple) -> str:
    return f"{t[2]}. {MONATE[t[1] - 1]} {t[0]}"


def jahreszeile(jahr: int) -> str:
    """Zeile der Tabelle zum 31. Dezember aus den `= .ja`-Tagen von `jahresabschluss_covid_zeilen`."""
    satz = abschnitt("theorem jahresabschluss_covid_zeilen ", "decide +kernel")
    ja = re.findall(rf"(aufstellung|offenlegung)Rechtzeitig ⟨{jahr}, 12, 31⟩ ⟨(\d+), (\d+), (\d+)⟩(?: \.(\w+))? = \.ja", satz)
    tage = {(art, w): datum((int(j), int(m), int(t))) for art, j, m, t, w in ja}
    mit = tage.get(("aufstellung", "ja"))
    ohne = tage.get(("aufstellung", "nein"))
    spaeter = mit if ohne else "keine Verlängerung"
    return f"| {jahr} | {ohne or mit} | {spaeter} | {tage.get(('offenlegung', ''))} |"


jahr_ab = haupt.index(JAHR_KOPF) if JAHR_KOPF in haupt else None
if jahr_ab is None:
    fehler.append("Kopfzeile der Tabelle zum 31. Dezember fehlt oder geändert")
else:
    jahr_bis = jahr_ab + 2
    while jahr_bis < len(haupt) and haupt[jahr_bis].startswith("|"):
        jahr_bis += 1
    ist_jahre = haupt[jahr_ab + 2:jahr_bis]
    soll_jahre = [jahreszeile(j) for j in (2019, 2020, 2021, 2022)]
    if ist_jahre != soll_jahre:
        fehler.append(f"Tabelle zum 31. Dezember: {ist_jahre} statt {soll_jahre}")
    haupt = haupt[:jahr_ab] + haupt[jahr_bis:]
if [z for z in haupt if z.startswith("| Anlass")] != [KOPF] * len(BEREICH):
    fehler.append("Eine Kopfzeile der Tabellen fehlt oder ist geändert")
seite_zeilen = [[c.strip() for c in z.strip("|").split("|")] for z in haupt
                if z.startswith("|") and not z.startswith(("| Anlass", "|---"))]
if len(seite_zeilen) != len(zeilen):
    fehler.append(f"Seite hat {len(seite_zeilen)} Zeilen, das Modul {len(zeilen)}")
for name, z in zip(zeilen, seite_zeilen):
    if len(z) != 6:
        fehler.append(f"{name}: {len(z)} Zellen")
        continue
    soll = frist(*dauer[name])
    if name in zusatz_art:
        art, d = zusatz_art[name]
        soll += (f" + {frist(*d)}" if art == "danach" else f", höchstens {frist(*d)}")
    for spalte, ist, erwartet in (("Dauer", z[1], soll), ("Ab wann", z[2], AB_WANN[beginn[name]]), ("Freie Tage", z[3], FREI[frei[name]])):
        if ist != erwartet:
            fehler.append(f"{name}: „{spalte}“ {ist!r} statt {erwartet!r}")
    pfade = re.findall(r"\((AustrianLawLean/[\w/]+)\.lean\)", z[5])
    if not pfade:
        fehler.append(f"{name}: Link auf das Modell fehlt")
    fehler += [f"{name}: {p} gibt es nicht" for p in pfade if not (ROOT / f"{p}.lean").is_file()]

if [s[0] for s in SOLL] != zeilen:
    fehler.append("Die Liste SOLL und die Zeilen des Moduls haben verschiedene Kennungen oder Reihenfolge")
for (name, anlass, folge, paragraph, nor, pfad), z in zip(SOLL, seite_zeilen):
    if len(z) != 6:
        continue
    ist = (z[0], z[4], " + ".join(t for t, _ in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", z[5]) if t != "Modell"),
           " ".join(re.findall(r"/((?:NOR|L[A-Z]{2})\d+)/", z[5])), " ".join(re.findall(r"\(AustrianLawLean/([\w/]+)\.lean\)", z[5])))
    for was, i, soll in zip(("Anlass", "Versäumt", "Paragraph", "Dokumentnummer", "Modulpfad"), ist, (anlass, folge, paragraph, nor, pfad)):
        if i != soll:
            fehler.append(f"{name}: {was} geändert ({i!r} statt {soll!r})")

PROSA = "\n".join(z for z in SEITE.splitlines() if not z.startswith("|"))
ist_belege = " ".join(re.findall(r"/((?:NOR|LNO)\d+)/", PROSA))
ist_zahlen = " ".join(re.findall(ZAHLWORT, re.sub(r"\]\([^)]*\)", "]", PROSA)))
if ist_belege != BELEGE:
    fehler.append(f"Belege der Hinweise geändert: {ist_belege!r} statt {BELEGE!r}")
if ist_zahlen != ZAHLEN:
    fehler.append(f"Zahlen der Hinweise geändert: {ist_zahlen!r} statt {ZAHLEN!r}")


def daten(text: str) -> set[tuple]:
    return {(int(j) if j else None, MONATE.index(m) + 1, int(t))
            for t, m, j in re.findall(r"(\d+)\. (" + "|".join(MONATE) + r")(?: (\d{4}))?", text)}


beispiele = {n: [(int(a), int(b), int(c)), (int(d), int(e), int(f))] for n, a, b, c, d, e, f in re.findall(
    r"\| \.(\w+) => \(⟨(\d+), (\d+), (\d+)⟩, ⟨(\d+), (\d+), (\d+)⟩\)", MODUL)}
for name, titel in BEREICH.items():
    teil = SEITE[SEITE.index(f"## {titel}\n"):]
    teil = teil[:teil.find("\n## ", 3)] if teil.find("\n## ", 3) > 0 else teil
    if "**Beispiel:**" not in teil:
        fehler.append(f"{name}: Beispiel fehlt")
        continue
    text = " ".join(teil[teil.index("**Beispiel:**"):].split("\n\n")[0].split())
    satz = abschnitt(f"theorem beispiel_{name} ", "decide +kernel")
    literale = {(int(j), int(m), int(t)) for j, m, t in re.findall(r"(?:tagNr |⟨)(\d{4}),? (\d+),? (\d+)", satz)}
    erlaubt = set(beispiele[name]) | literale | ZUSAETZLICH.get(name, set())
    ist = daten(text)
    ohne_jahr = {(m, t) for _, m, t in erlaubt}
    fremd = {d for d in ist if (d[0] is not None and d not in erlaubt) or (d[0] is None and d[1:] not in ohne_jahr)}
    if fremd:
        fehler.append(f"{name}: Daten im Beispiel ohne Satz: {sorted(fremd, key=str)}")
    for j, m, t in beispiele[name]:
        if not any(d[1:] == (m, t) and d[0] in (j, None) for d in ist):
            fehler.append(f"{name}: Das Beispiel nennt den {t}. {MONATE[m - 1]} {j} nicht")

for slug in re.findall(r"\]\(fragen/([\w-]+)\.html", SEITE):
    titel = []
    for datei in (ROOT / "AustrianLawLean/Fragen").glob("*.lean"):
        kopf = re.search(r"^# (?:Fragen:\s*)?(.+)$", datei.read_text(encoding="utf-8"), re.M)
        t = kopf.group(1).strip().lower() if kopf else datei.stem.lower()
        for a, b in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
            t = t.replace(a, b)
        titel.append(re.sub(r"[^a-z0-9]+", "-", t).strip("-"))
    if slug not in titel:
        fehler.append(f"Link auf fragen/{slug}.html: keine Fragen-Datei mit diesem Titel")

# Jedes Datum der COVID-Tabelle und der Absätze danach steht in einem Satz des Moduls.
def literale_von(name: str) -> set[tuple]:
    satz = abschnitt(f"theorem {name} ", "decide +kernel")
    return {(int(j), int(m), int(t)) for j, m, t in re.findall(r"(?:tagNr |⟨)(\d{4}),? (\d+),? (\d+)", satz)}


pruefen = [("\n".join(covid_zeilen), "jahresabschluss_covid_tabelle", set())]
for anfang, (name, extra) in DATEN_SAETZE.items():
    if anfang not in SEITE:
        fehler.append(f"Absatz {anfang} fehlt")
        continue
    pruefen.append((" ".join(SEITE[SEITE.index(anfang):].split("\n* ")[0].split("\n\n")[0].split()), name, extra))
for text, name, extra in pruefen:
    erlaubt = literale_von(name) | extra
    ohne_jahr = {(m, t) for _, m, t in erlaubt}
    fremd = {d for d in daten(text) if (d[0] is not None and d not in erlaubt) or (d[0] is None and d[1:] not in ohne_jahr)}
    if fremd:
        fehler.append(f"Daten ohne Satz {name}: {sorted(fremd, key=str)}")


# Jedes Datum der Tabelle zur Steuererklärung steht als `tagNr` im Modul.
ERKLAERUNG = (ROOT / "AustrianLawLean/BAO/Erklaerung133.lean").read_text(encoding="utf-8")
belegt = {(int(j), int(m), int(t)) for j, m, t in re.findall(r"tagNr (\d{4}) (\d+) (\d+)", ERKLAERUNG + abschnitt("theorem beispiel_voranmeldung ", "decide +kernel"))}
fremd = {d for d in daten("\n".join(SOLL_ERKLAERUNG)) if d[0] is not None and d not in belegt}
if fremd:
    fehler.append(f"Daten zur Steuererklärung ohne Satz: {sorted(fremd)}")


# Antworttexte der Fragen zum Jahresabschluss: jedes Datum steht im Satz darunter.
FRAGEN = (ROOT / "AustrianLawLean/Fragen/Alltagsfristen.lean").read_text(encoding="utf-8")
for name in ("frage_jahresabschluss_fristen_2026", "frage_jahresabschluss_2021", "frage_jahresabschluss_2022"):
    davor = FRAGEN[:FRAGEN.index(f"theorem {name} ")]
    frage = " ".join(davor[davor.rindex("/--"):].split())
    ab = FRAGEN.index(f"theorem {name} ")
    satz = FRAGEN[ab:FRAGEN.index("decide +kernel", ab)]
    erlaubt = {(int(j), int(m), int(t)) for j, m, t in re.findall(r"⟨(\d{4}), (\d+), (\d+)⟩", satz)}
    fremd = {d for d in daten(frage) if d not in erlaubt}
    if fremd:
        fehler.append(f"{name}: Daten in Frage oder Antwort ohne Satz: {sorted(fremd, key=str)}")


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


tabellenzeilen = [z for z in alle_zeilen if z.startswith("|") and not z.startswith("|---")]
ist_summen = " ".join(pruefsumme(z) for z in tabellenzeilen)
ist_rest = pruefsumme("\n".join(z for z in alle_zeilen if not z.startswith("|") or z.startswith("|---")))
ist_fehlerseite = pruefsumme((ROOT / "site/fehler/covid-gesg-bilanzstichtage.md").read_text(encoding="utf-8"))
if "--summen" in sys.argv:
    print(ist_summen)
    print(ist_rest)
    print(ist_fehlerseite)
    sys.exit(0)
if ist_summen != SOLL_SUMMEN:
    for i, (a, b) in enumerate(zip(ist_summen.split(), SOLL_SUMMEN.split())):
        if a != b:
            fehler.append(f"Tabellenzeile {i + 1} geändert: {tabellenzeilen[i][:80]!r}")
            break
    if len(ist_summen.split()) != len(SOLL_SUMMEN.split()):
        fehler.append(f"{len(ist_summen.split())} Tabellenzeilen statt {len(SOLL_SUMMEN.split())}")
if ist_fehlerseite != SOLL_FEHLERSEITE:
    fehler.append("Fehlerseite covid-gesg-bilanzstichtage.md geändert")
if ist_rest != SOLL_REST:
    fehler.append("Text außerhalb der Tabellen geändert")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(seite_zeilen)} Zeilen und {len(BEREICH)} Beispiele stimmen mit dem Modul überein")
