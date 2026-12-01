import { LightningElement, wire } from 'lwc';
import getPublishedProjects from '@salesforce/apex/ProjectConsultationController.getPublishedProjects';

export default class ProjectConsultation extends LightningElement {
    projects;
    error;

    @wire(getPublishedProjects)
    wiredProjects({ data, error }) {
        if (data) {
            this.projects = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.projects = undefined;
        }
    }

    get hasProjects() {
        return this.projects && this.projects.length > 0;
    }

    get showEmpty() {
        return this.projects && this.projects.length === 0;
    }
}
