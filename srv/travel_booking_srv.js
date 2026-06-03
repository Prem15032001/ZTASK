const cds = require('@sap/cds')
module.exports = cds.service.impl(async function () {
    
    this.on('Accept', 'Travels', async (req) => {
        const travelUUID = req.params[0].travel_uuid;
        await UPDATE('Travel')
            .set({
                overallStatus: 'O'
            })
            .where({
                travel_uuid: travelUUID
            })
        return 'Accepted';
    })

    this.on('Reject', 'Travels', async (req) => {

        //console.log("Reject button clicked")

        const travelUUID = req.params[0].travel_uuid

        //console.log("Travel UUID:", travelUUID)

        await UPDATE('Travel')
            .set({
                overallStatus: 'X'
            })
            .where({
                travel_uuid: travelUUID
            })

       // req.notify("Travel Rejected Successfully")

        return 'Rejected';
    });
    this.before(['UPDATE','CREATE'],'Travels',async (req) => {
        if(!req.data.overallStatus) {
            req.data.overallStatus = 'O';
        }
    });
    this.before(['CREATE','UPDATE'],'Travels',async (req) => {
        if(!req.data.travelId) {
            req.error(400,'Travel ID Must be defined');
        }
        if(!req.data.agencyId) {
            req.error(400,'Agency ID Must be defined');
        }
            if(!req.data.customerId) {
            req.error(400,'Customer ID Must be defined');
        }

    });
});
